import { useState } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { useForm } from 'react-hook-form';
import { Info, MapPin, Image as ImageIcon, BookOpen, X, Check, ChevronRight } from 'lucide-react';
import toast from 'react-hot-toast';
import { uploadFileToR2 } from '../../lib/storage';
import { addPlace } from '../../services/placesService';

const STEPS = [
  { label: 'General Info', icon: <Info size={14} /> },
  { label: 'Geometry', icon: <MapPin size={14} /> },
  { label: 'Visual History', icon: <ImageIcon size={14} /> },
  { label: 'Narrative', icon: <BookOpen size={14} /> },
];

const TAGS = ['UNESCO Site', 'War Memorial', 'Architectural Heritage', 'Mughal Era', 'British Colonial', 'Pala Dynasty', 'Buddhist', 'Islamic', 'Hindu', 'Archaeological'];
const CATEGORIES = ['Mosque', 'Fort', 'Palace', 'Temple', 'Church', 'Archaeological Site', 'Monument', 'Museum', 'Landmark', 'Artifact', 'Nature', 'Historical Site'];
const DISTRICTS = ['Dhaka', 'Chittagong', 'Rajshahi', 'Khulna', 'Sylhet', 'Barisal', 'Rangpur', 'Mymensingh', 'Naogaon', 'Bagerhat', 'Comilla', 'Narayanganj', 'Dinajpur'];

export default function AddEditPlaceForm() {
  const navigate = useNavigate();
  const { id } = useParams();
  const isEdit = Boolean(id);
  const [step, setStep] = useState(0);
  const [selectedTags, setSelectedTags] = useState<string[]>([]);
  const [photoError, setPhotoError] = useState<string | null>(null);
  const [tagError, setTagError] = useState<string | null>(null);
  
  // Store the raw File object to upload later, and the object URL for local preview
  const [archivalPhotoFile, setArchivalPhotoFile] = useState<File | null>(null);
  const [modernPhotoFile, setModernPhotoFile] = useState<File | null>(null);
  const [archivalPhotoPreview, setArchivalPhotoPreview] = useState<string | null>(null);
  const [modernPhotoPreview, setModernPhotoPreview] = useState<string | null>(null);

  const { register, handleSubmit, trigger, formState: { errors } } = useForm({
    defaultValues: { name: '', constructionYear: '', descriptionBn: '', latitude: '23.7275', longitude: '90.4019', archivalYear: '', conditionNotes: '', historicalImportance: '', district: 'Dhaka', division: 'Dhaka', category: 'Mosque' }
  });

  const toggleTag = (tag: string) => {
    setSelectedTags(prev => prev.includes(tag) ? prev.filter(t => t !== tag) : [...prev, tag]);
  };

  const handleFileUpload = (type: 'archival' | 'modern') => {
    const input = document.createElement('input');
    input.type = 'file';
    input.accept = 'image/*';
    input.onchange = (e) => {
      const file = (e.target as HTMLInputElement).files?.[0];
      if (file) {
        // Just save to state and preview locally. DO NOT UPLOAD YET.
        const previewUrl = URL.createObjectURL(file);
        if (type === 'archival') {
          setArchivalPhotoFile(file);
          setArchivalPhotoPreview(previewUrl);
        } else {
          setModernPhotoFile(file);
          setModernPhotoPreview(previewUrl);
        }
      }
    };
    input.click();
  };

  const onSubmit = async (data: any) => {
    toast.loading('Publishing...', { id: 'save' });
    try {
      let modernUrl = null;
      let archivalUrl = null;

      // 1. Upload photos to Cloudflare R2 FIRST if they were selected
      if (modernPhotoFile) {
        toast.loading('Uploading modern photo...', { id: 'save' });
        modernUrl = await uploadFileToR2(modernPhotoFile, 'places');
      }
      if (archivalPhotoFile) {
        toast.loading('Uploading archival photo...', { id: 'save' });
        archivalUrl = await uploadFileToR2(archivalPhotoFile, 'places');
      }

      toast.loading('Saving to database...', { id: 'save' });

      // 2. Build the document to save to Firebase
      const placeToSave = {
        name: data.name,
        nameEn: data.name,
        descriptionBn: data.descriptionBn,
        district: data.district,
        division: data.division,
        country: 'Bangladesh',
        location: `${data.district}, Bangladesh`,
        latitude: parseFloat(data.latitude),
        longitude: parseFloat(data.longitude),
        category: data.category,
        historicalImportance: data.historicalImportance,
        constructionYear: data.constructionYear,
        images: [] as any[],
        sourceReferences: [],
        status: 'verified',
        tags: selectedTags,
      };

      if (modernUrl) {
        placeToSave.images.push({ id: Date.now().toString(), url: modernUrl, type: 'modern' });
      }
      if (archivalUrl) {
        placeToSave.images.push({ id: (Date.now() + 1).toString(), url: archivalUrl, type: 'archival', year: data.archivalYear });
      }

      // 3. Save directly to Firebase
      await addPlace(placeToSave as any);

      toast.success(isEdit ? 'Place updated successfully!' : 'Place published successfully!', { id: 'save' });
      navigate('/historical-places');
    } catch (err) {
      console.error(err);
      toast.error('Failed to save place', { id: 'save' });
    }
  };

  const handleSaveDraft = () => {
    toast.success('Draft saved!');
    navigate('/historical-places');
  };

  const handleNextStep = async () => {
    let fieldsToValidate: string[] = [];
    if (step === 0) fieldsToValidate = ['name', 'category', 'district'];
    if (step === 1) fieldsToValidate = ['latitude', 'longitude'];
    if (step === 2) {
      // Require at least the modern photo
      if (!modernPhotoFile) {
        setPhotoError('A modern (current) photo is required.');
        return;
      }
      setPhotoError(null);
      setStep(s => s + 1);
      return;
    }
    const isValid = await trigger(fieldsToValidate as any);
    if (isValid) setStep(s => s + 1);
  };

  const handlePublish = handleSubmit(async (data) => {
    // Validate step 4 fields before submitting
    const narrativeValid = await trigger(['historicalImportance']);
    if (!narrativeValid) return;
    if (selectedTags.length === 0) {
      setTagError('Please select at least one heritage tag.');
      return;
    }
    setTagError(null);
    await onSubmit(data);
  });

  return (
    <div>
      <div className="page-header-breadcrumb" style={{ marginBottom: 8 }}>
        <a href="/historical-places">Historical Places</a>
        <span>›</span>
        <span>{isEdit ? 'Edit Location' : 'Add New Location'}</span>
      </div>

      <div className="page-header" style={{ marginBottom: 24 }}>
        <div>
          <h1 className="page-title">{isEdit ? 'Edit Historical Landmark' : 'Curate Historical Landmark'}</h1>
          <p className="page-subtitle">Create a comprehensive record for a new site. Ensure historical accuracy and provide high-quality visual documentation for the digital archive.</p>
        </div>
      </div>

      <div className="stepper">
        {STEPS.map((s, i) => (
          <div key={i} className={`step-item ${i < step ? 'completed' : ''} ${i === step ? 'active' : ''}`}>
            <div className="step-circle">
              {i < step ? <Check size={14} /> : i + 1}
            </div>
            <div className="step-label">{s.label}</div>
          </div>
        ))}
      </div>

      <div>
        {step === 0 && (
          <div>
            <div className="form-section">
              <div className="form-section-header">
                <div className="form-section-icon"><Info size={14} /></div>
                General Information
              </div>
              <div className="form-grid-2" style={{ marginBottom: 16 }}>
                <div className="form-group">
                  <label className="form-label">Place Name (English) <span>*</span></label>
                  <input {...register('name', { required: 'Name is required' })} className={`form-input ${errors.name ? 'error' : ''}`} placeholder="e.g. Curzon Hall" />
                  {errors.name && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.name.message as string}</span>}
                </div>
                <div className="form-group">
                  <label className="form-label">Construction Year / Era</label>
                  <input {...register('constructionYear')} className="form-input" placeholder="e.g. 1904" />
                </div>
              </div>
              <div className="form-grid-2" style={{ marginBottom: 16 }}>
                <div className="form-group">
                  <label className="form-label">District <span>*</span></label>
                  <select {...register('district', { required: 'District is required' })} className="form-input form-select">
                    {DISTRICTS.map(d => <option key={d}>{d}</option>)}
                  </select>
                </div>
                <div className="form-group">
                  <label className="form-label">Category <span>*</span></label>
                  <select {...register('category', { required: 'Category is required' })} className="form-input form-select">
                    {CATEGORIES.map(c => <option key={c}>{c}</option>)}
                  </select>
                </div>
              </div>
              <div className="form-group">
                <label className="form-label">Description in Bangla</label>
                <textarea {...register('descriptionBn')} className="form-input form-textarea" placeholder="কার্জন হল ঢাকা বিশ্ববিদ্যালয়ের বিজ্ঞান অনুষদের একটি ভবন..." />
              </div>
            </div>
          </div>
        )}

        {step === 1 && (
          <div className="form-section">
            <div className="form-section-header">
              <div className="form-section-icon"><MapPin size={14} /></div>
              Location Geometry
            </div>
            <div style={{ display: 'grid', gridTemplateColumns: '1fr 200px', gap: 16 }}>
              <div>
                <div style={{ background: '#e8f4e8', borderRadius: 'var(--radius-lg)', height: 220, display: 'flex', alignItems: 'center', justifyContent: 'center', border: '1px solid var(--border)', fontSize: 48, color: 'var(--success)' }}>
                  🗺️
                  <div style={{ marginLeft: 12, textAlign: 'center' }}>
                    <div style={{ fontSize: 13, color: 'var(--text-secondary)', fontWeight: 500 }}>Interactive Map</div>
                    <div style={{ fontSize: 11.5, color: 'var(--text-muted)', marginTop: 4 }}>Click to set location</div>
                  </div>
                </div>
              </div>
              <div style={{ display: 'flex', flexDirection: 'column', gap: 12, justifyContent: 'center' }}>
                <div className="form-group">
                  <label className="form-label">Latitude <span>*</span></label>
                  <input {...register('latitude', { required: 'Latitude is required', pattern: { value: /^-?[0-9]*\.?[0-9]+$/, message: 'Invalid number' } })} className="form-input" placeholder="23.7275" />
                  {errors.latitude && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.latitude.message as string}</span>}
                </div>
                <div className="form-group">
                  <label className="form-label">Longitude <span>*</span></label>
                  <input {...register('longitude', { required: 'Longitude is required', pattern: { value: /^-?[0-9]*\.?[0-9]+$/, message: 'Invalid number' } })} className="form-input" placeholder="90.4019" />
                  {errors.longitude && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.longitude.message as string}</span>}
                </div>
                <p style={{ fontSize: 11, color: 'var(--text-muted)', lineHeight: 1.5 }}>* Move the map marker to precisely pin the entrance of the location.</p>
              </div>
            </div>
          </div>
        )}

        {step === 2 && (
          <div className="form-section">
            <div className="form-section-header">
              <div className="form-section-icon"><ImageIcon size={14} /></div>
              Visual History Comparison
            </div>
            <div className="form-grid-2">
              <div>
                <div style={{ textAlign: 'center', marginBottom: 10, fontSize: 13, fontWeight: 600, color: 'var(--text-secondary)' }}>Archival Photo ("Then")</div>
                {archivalPhotoPreview ? (
                  <div style={{ position: 'relative' }}>
                    <img src={archivalPhotoPreview} alt="Archival" style={{ width: '100%', height: 180, objectFit: 'cover', borderRadius: 'var(--radius)', border: '1px solid var(--border)' }} />
                    <button type="button" className="btn-icon" style={{ position: 'absolute', top: 6, right: 6, background: 'rgba(0,0,0,0.5)', color: '#fff', border: 'none' }} onClick={() => { setArchivalPhotoPreview(null); setArchivalPhotoFile(null); }}><X size={12} /></button>
                  </div>
                ) : (
                  <div className="upload-zone" onClick={() => handleFileUpload('archival')}>
                    <ImageIcon size={28} className="upload-zone-icon" />
                    <div className="upload-zone-text">Click to select archival photo</div>
                    <div className="upload-zone-sub">PNG, JPG up to 10MB</div>
                  </div>
                )}
                <input {...register('archivalYear')} className="form-input" style={{ marginTop: 8 }} placeholder="Year of photo (e.g. 1920)" />
              </div>
              <div>
                <div style={{ textAlign: 'center', marginBottom: 10, fontSize: 13, fontWeight: 600, color: 'var(--text-secondary)' }}>Modern Photo ("Now")</div>
                {modernPhotoPreview ? (
                  <div style={{ position: 'relative' }}>
                    <img src={modernPhotoPreview} alt="Modern" style={{ width: '100%', height: 180, objectFit: 'cover', borderRadius: 'var(--radius)', border: '1px solid var(--border)' }} />
                    <button type="button" className="btn-icon" style={{ position: 'absolute', top: 6, right: 6, background: 'rgba(0,0,0,0.5)', color: '#fff', border: 'none' }} onClick={() => { setModernPhotoPreview(null); setModernPhotoFile(null); }}><X size={12} /></button>
                  </div>
                ) : (
                  <div className="upload-zone" onClick={() => handleFileUpload('modern')}>
                    <ImageIcon size={28} className="upload-zone-icon" />
                    <div className="upload-zone-text">Click to select modern photo</div>
                    <div className="upload-zone-sub">High-res required</div>
                  </div>
                )}
                <input {...register('conditionNotes')} className="form-input" style={{ marginTop: 8 }} placeholder="Current condition notes" />
              </div>
            </div>
            {photoError && (
              <div style={{ marginTop: 12, padding: '10px 14px', background: 'var(--danger-light, #fff0f0)', borderRadius: 'var(--radius)', border: '1px solid var(--danger)', color: 'var(--danger)', fontSize: 12.5 }}>
                ⚠️ {photoError}
              </div>
            )}
          </div>
        )}

        {step === 3 && (
          <div className="form-section">
            <div className="form-section-header">
              <div className="form-section-icon"><BookOpen size={14} /></div>
              Narrative Significance
            </div>
            <div className="form-group" style={{ marginBottom: 16 }}>
              <label className="form-label">Historical Importance & Significance <span>*</span></label>
              <textarea
                {...register('historicalImportance', { required: 'Please describe the historical importance of this place.' })}
                className={`form-input form-textarea ${errors.historicalImportance ? 'error' : ''}`}
                style={{ minHeight: 120 }}
                placeholder="Describe why this place is important to the national identity or local heritage..."
              />
              {errors.historicalImportance && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.historicalImportance.message as string}</span>}
            </div>
            <div style={{ marginBottom: 8, fontSize: 12.5, fontWeight: 600, color: 'var(--text-secondary)' }}>
              Heritage Tags <span style={{ color: 'var(--danger)' }}>*</span> <span style={{ fontSize: 11.5, fontWeight: 400, color: 'var(--text-muted)' }}>(select at least one)</span>
            </div>
            <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8 }}>
              {TAGS.map(tag => (
                <button key={tag} type="button" className={`tag-btn ${selectedTags.includes(tag) ? 'selected' : ''}`} onClick={() => { toggleTag(tag); setTagError(null); }}>
                  {selectedTags.includes(tag) && <Check size={11} />}
                  {tag}
                </button>
              ))}
            </div>
            {tagError && (
              <div style={{ marginTop: 10, padding: '10px 14px', background: 'var(--danger-light, #fff0f0)', borderRadius: 'var(--radius)', border: '1px solid var(--danger)', color: 'var(--danger)', fontSize: 12.5 }}>
                ⚠️ {tagError}
              </div>
            )}
          </div>
        )}

        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', paddingTop: 8 }}>
          <button type="button" className="btn btn-secondary" style={{ color: 'var(--danger)', borderColor: 'var(--danger-light)' }} onClick={() => navigate('/historical-places')}>
            <X size={14} /> Discard Draft
          </button>
          <div style={{ display: 'flex', gap: 10 }}>
            {step > 0 && (
              <button type="button" className="btn btn-secondary" onClick={() => setStep(s => s - 1)}>
                Back
              </button>
            )}
            <button type="button" className="btn btn-secondary" onClick={handleSaveDraft}>
              Save as Draft
            </button>
            {step < STEPS.length - 1 ? (
              <button type="button" className="btn btn-primary" onClick={(e) => { e.preventDefault(); handleNextStep(); }}>
                Next <ChevronRight size={14} />
              </button>
            ) : (
              <button type="button" className="btn btn-primary" onClick={handlePublish}>
                Finalize & Publish <ChevronRight size={14} />
              </button>
            )}
          </div>
        </div>
      </div>
    </div>
  );
}
