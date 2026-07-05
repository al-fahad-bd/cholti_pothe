import { useState, useEffect } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { useForm } from 'react-hook-form';
import { Info, MapPin, Image as ImageIcon, BookOpen, X, Check, ChevronRight } from 'lucide-react';
import { MapContainer, Marker, TileLayer, useMap, useMapEvents } from 'react-leaflet';
import L from 'leaflet';
import 'leaflet/dist/leaflet.css';
import markerIcon2x from 'leaflet/dist/images/marker-icon-2x.png';
import markerIcon from 'leaflet/dist/images/marker-icon.png';
import markerShadow from 'leaflet/dist/images/marker-shadow.png';
import toast from 'react-hot-toast';
import { uploadFileToR2 } from '../../lib/storage';
import { addPlace, getPlaceById } from '../../services/placesService';

const STEPS = [
  { label: 'General Info', icon: <Info size={14} /> },
  { label: 'Geometry', icon: <MapPin size={14} /> },
  { label: 'Media & Condition', icon: <ImageIcon size={14} /> },
  { label: 'Narrative', icon: <BookOpen size={14} /> },
];

const TAGS = ['UNESCO Site', 'War Memorial', 'Architectural Heritage', 'Mughal Era', 'British Colonial', 'Pala Dynasty', 'Buddhist', 'Islamic', 'Hindu', 'Archaeological'];
const CATEGORIES = ['Mosque', 'Fort', 'Palace', 'Temple', 'Church', 'Archaeological Site', 'Monument', 'Museum', 'Landmark', 'Artifact', 'Nature', 'Historical Site'];
const DISTRICTS = [
  'Bagerhat', 'Bandarban', 'Barguna', 'Barisal', 'Bhola', 'Bogra', 'Brahmanbaria', 'Chandpur', 'Chapai Nawabganj',
  'Chittagong', "Cox's Bazar", 'Comilla', 'Dhaka', 'Dinajpur', 'Faridpur', 'Feni', 'Gaibandha', 'Gazipur', 'Gopalganj',
  'Habiganj', 'Jamalpur', 'Jessore', 'Jhalokati', 'Jhenaidah', 'Joypurhat', 'Khagrachhari', 'Khulna', 'Kishoreganj',
  'Kurigram', 'Kushtia', 'Lakshmipur', 'Lalmonirhat', 'Madaripur', 'Magura', 'Manikganj', 'Meherpur', 'Moulvibazar',
  'Munshiganj', 'Mymensingh', 'Naogaon', 'Narail', 'Narayanganj', 'Narsingdi', 'Natore', 'Netrakona', 'Nilphamari',
  'Noakhali', 'Pabna', 'Panchagarh', 'Patuakhali', 'Pirojpur', 'Rajbari', 'Rajshahi', 'Rangamati', 'Rangpur',
  'Satkhira', 'Shariatpur', 'Sherpur', 'Sirajganj', 'Sunamganj', 'Sylhet', 'Tangail', 'Thakurgaon'
].sort((a, b) => a.localeCompare(b));

const DISTRICT_BN_MAP: Record<string, string> = {
  Bagerhat: 'বাগেরহাট',
  Bandarban: 'বান্দরবান',
  Barguna: 'বরগুনা',
  Barisal: 'বরিশাল',
  Bhola: 'ভোলা',
  Bogra: 'বগুড়া',
  Brahmanbaria: 'ব্রাহ্মণবাড়িয়া',
  Chandpur: 'চাঁদপুর',
  'Chapai Nawabganj': 'চাঁপাইনবাবগঞ্জ',
  Chittagong: 'চট্টগ্রাম',
  "Cox's Bazar": 'কক্সবাজার',
  Comilla: 'কুমিল্লা',
  Dhaka: 'ঢাকা',
  Dinajpur: 'দিনাজপুর',
  Faridpur: 'ফরিদপুর',
  Feni: 'ফেনী',
  Gaibandha: 'গাইবান্ধা',
  Gazipur: 'গাজীপুর',
  Gopalganj: 'গোপালগঞ্জ',
  Habiganj: 'হবিগঞ্জ',
  Jamalpur: 'জামালপুর',
  Jessore: 'যশোর',
  Jhalokati: 'ঝালকাঠি',
  Jhenaidah: 'ঝিনাইদহ',
  Joypurhat: 'জয়পুরহাট',
  Khagrachhari: 'খাগড়াছড়ি',
  Khulna: 'খুলনা',
  Kishoreganj: 'কিশোরগঞ্জ',
  Kurigram: 'কুড়িগ্রাম',
  Kushtia: 'কুষ্টিয়া',
  Lakshmipur: 'লক্ষ্মীপুর',
  Lalmonirhat: 'লালমনিরহাট',
  Madaripur: 'মাদারীপুর',
  Magura: 'মাগুরা',
  Manikganj: 'মানিকগঞ্জ',
  Meherpur: 'মেহেরপুর',
  Moulvibazar: 'মৌলভীবাজার',
  Munshiganj: 'মুন্সিগঞ্জ',
  Mymensingh: 'ময়মনসিংহ',
  Naogaon: 'নওগাঁ',
  Narail: 'নড়াইল',
  Narayanganj: 'নারায়ণগঞ্জ',
  Narsingdi: 'নরসিংদী',
  Natore: 'নাটোর',
  Netrakona: 'নেত্রকোনা',
  Nilphamari: 'নীলফামারী',
  Noakhali: 'নোয়াখালী',
  Pabna: 'পাবনা',
  Panchagarh: 'পঞ্চগড়',
  Patuakhali: 'পটুয়াখালী',
  Pirojpur: 'পিরোজপুর',
  Rajbari: 'রাজবাড়ী',
  Rajshahi: 'রাজশাহী',
  Rangamati: 'রাঙামাটি',
  Rangpur: 'রংপুর',
  Satkhira: 'সাতক্ষীরা',
  Shariatpur: 'শরীয়তপুর',
  Sherpur: 'শেরপুর',
  Sirajganj: 'সিরাজগঞ্জ',
  Sunamganj: 'সুনামগঞ্জ',
  Sylhet: 'সিলেট',
  Tangail: 'টাঙ্গাইল',
  Thakurgaon: 'ঠাকুরগাঁও',
};

const CATEGORY_BN_MAP: Record<string, string> = {
  Mosque: 'মসজিদ',
  Fort: 'কেল্লা',
  Palace: 'প্রাসাদ',
  Temple: 'মন্দির',
  Church: 'গির্জা',
  'Archaeological Site': 'প্রত্নতাত্ত্বিক স্থান',
  Monument: 'স্মৃতিস্তম্ভ',
  Museum: 'জাদুঘর',
  Landmark: 'ল্যান্ডমার্ক',
  Artifact: 'নিদর্শন',
  Nature: 'প্রকৃতি',
  'Historical Site': 'ঐতিহাসিক স্থান',
};

const TAG_BN_MAP: Record<string, string> = {
  'UNESCO Site': 'ইউনেস্কো সাইট',
  'War Memorial': 'যুদ্ধস্মারক',
  'Architectural Heritage': 'স্থাপত্য ঐতিহ্য',
  'Mughal Era': 'মুঘল যুগ',
  'British Colonial': 'ব্রিটিশ ঔপনিবেশিক',
  'Pala Dynasty': 'পাল রাজবংশ',
  Buddhist: 'বৌদ্ধ',
  Islamic: 'ইসলামিক',
  Hindu: 'হিন্দু',
  Archaeological: 'প্রত্নতাত্ত্বিক',
};
const DEFAULT_LAT = 23.7275;
const DEFAULT_LNG = 90.4019;

const leafletMarkerIcon = new L.Icon({
  iconRetinaUrl: markerIcon2x,
  iconUrl: markerIcon,
  shadowUrl: markerShadow,
  iconSize: [25, 41],
  iconAnchor: [12, 41],
  popupAnchor: [1, -34],
  shadowSize: [41, 41],
});

function MapClickHandler({ onPick }: { onPick: (lat: number, lng: number) => void }) {
  useMapEvents({
    click(e) {
      onPick(e.latlng.lat, e.latlng.lng);
    },
  });
  return null;
}

function RecenterMap({ center }: { center: [number, number] }) {
  const map = useMap();
  useEffect(() => {
    map.setView(center);
  }, [center, map]);
  return null;
}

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
  const [audioFile, setAudioFile] = useState<File | null>(null);
  const [audioPreviewUrl, setAudioPreviewUrl] = useState<string | null>(null);
  const [audioFileName, setAudioFileName] = useState<string>('');
  const [galleryItems, setGalleryItems] = useState<Array<{ url: string; file?: File; isExisting?: boolean }>>([]);
  const [loadedPlace, setLoadedPlace] = useState<any>(null);
  const [locationSearch, setLocationSearch] = useState('');
  const [locationResults, setLocationResults] = useState<Array<{ display_name: string; lat: string; lon: string }>>([]);
  const [isSearchingLocation, setIsSearchingLocation] = useState(false);

  const { register, handleSubmit, trigger, reset, watch, setValue, formState: { errors } } = useForm({
    defaultValues: {
      nameBn: '',
      nameEn: '',
      constructionYear: '',
      constructionYearEn: '',
      descriptionBn: '',
      descriptionEn: '',
      latitude: String(DEFAULT_LAT),
      longitude: String(DEFAULT_LNG),
      locationBn: '',
      locationEn: '',
      archivalYear: '',
      archivalYearEn: '',
      conditionNotes: '',
      conditionNotesEn: '',
      historicalImportance: '',
      historicalImportanceBn: '',
      district: 'Dhaka',
      division: 'Dhaka',
      category: 'Mosque'
    }
  });

  useEffect(() => {
    if (isEdit && id) {
      const loadPlace = async () => {
        const loadToast = toast.loading('Loading place details...');
        try {
          const place = await getPlaceById(id);
          if (place) {
            setLoadedPlace(place);
            setSelectedTags(place.tags || []);
            
            const modernImg = place.images?.find(img => img.type === 'modern');
            if (modernImg) {
              setModernPhotoPreview(modernImg.url);
            }
            const archivalImg = place.images?.find(img => img.type === 'archival');
            if (archivalImg) {
              setArchivalPhotoPreview(archivalImg.url);
            }
            if (place.audioGuideUrl) {
              setAudioPreviewUrl(place.audioGuideUrl);
              setAudioFileName(place.audioGuideName || 'Existing audio guide');
            }
            if (Array.isArray(place.galleryImages)) {
              setGalleryItems(place.galleryImages.map((url: string) => ({ url, isExisting: true })));
            }

            reset({
              nameBn: place.name || '',
              nameEn: place.nameEn || '',
              constructionYear: place.constructionYear || '',
              constructionYearEn: place.constructionYearEn || '',
              descriptionBn: place.descriptionBn || '',
              descriptionEn: place.descriptionEn || '',
              latitude: String(place.latitude || '23.7275'),
              longitude: String(place.longitude || '90.4019'),
              locationBn: place.locationBn || '',
              locationEn: place.location || '',
              archivalYear: archivalImg?.year || '',
              archivalYearEn: archivalImg?.yearEn || '',
              conditionNotes: place.conditionNotes || '',
              conditionNotesEn: place.conditionNotesEn || '',
              historicalImportance: place.historicalImportance || '',
              historicalImportanceBn: place.historicalImportanceBn || '',
              district: place.district || 'Dhaka',
              division: place.division || 'Dhaka',
              category: place.category || 'Mosque',
            });
            toast.success('Place loaded successfully!', { id: loadToast });
          } else {
            toast.error('Place not found', { id: loadToast });
          }
        } catch (err) {
          console.error(err);
          toast.error('Failed to load place details', { id: loadToast });
        }
      };
      loadPlace();
    }
  }, [isEdit, id, reset]);

  const toggleTag = (tag: string) => {
    setSelectedTags(prev => prev.includes(tag) ? prev.filter(t => t !== tag) : [...prev, tag]);
  };

  const handleFileUpload = (type: 'archival' | 'modern' | 'audio' | 'gallery') => {
    const input = document.createElement('input');
    input.type = 'file';
    input.accept = type === 'audio' ? 'audio/*' : 'image/*';
    if (type === 'gallery') input.multiple = true;
    input.onchange = (e) => {
      const files = Array.from((e.target as HTMLInputElement).files || []);
      if (files.length > 0) {
        if (type === 'gallery') {
          const nextItems = files.map((file) => ({ url: URL.createObjectURL(file), file }));
          setGalleryItems((prev) => [...prev, ...nextItems]);
          return;
        }

        const file = files[0];
        const previewUrl = URL.createObjectURL(file);
        if (type === 'archival') {
          setArchivalPhotoFile(file);
          setArchivalPhotoPreview(previewUrl);
        } else if (type === 'modern') {
          setModernPhotoFile(file);
          setModernPhotoPreview(previewUrl);
        } else if (type === 'audio') {
          setAudioFile(file);
          setAudioPreviewUrl(previewUrl);
          setAudioFileName(file.name);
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
      let audioGuideUrl = loadedPlace?.audioGuideUrl || null;
      let audioGuideName = loadedPlace?.audioGuideName || '';

      // 1. Upload photos to Cloudflare R2 FIRST if they were selected
      if (modernPhotoFile) {
        toast.loading('Uploading modern photo...', { id: 'save' });
        modernUrl = await uploadFileToR2(modernPhotoFile, 'places');
      }
      if (archivalPhotoFile) {
        toast.loading('Uploading archival photo...', { id: 'save' });
        archivalUrl = await uploadFileToR2(archivalPhotoFile, 'places');
      }
      if (audioFile) {
        toast.loading('Uploading audio guide...', { id: 'save' });
        audioGuideUrl = await uploadFileToR2(audioFile, 'places');
        audioGuideName = audioFile.name;
      }

      let galleryImages: string[] = [];
      if (galleryItems.length > 0) {
        toast.loading('Uploading gallery images...', { id: 'save' });
        for (const item of galleryItems) {
          if (item.file) {
            const uploadedUrl = await uploadFileToR2(item.file, 'places');
            galleryImages.push(uploadedUrl);
          } else {
            galleryImages.push(item.url);
          }
        }
      }

      toast.loading('Saving to database...', { id: 'save' });

      // 2. Build the document to save to Firebase
      const selectedDistrictBn = DISTRICT_BN_MAP[data.district] || data.district;
      const selectedCategoryBn = CATEGORY_BN_MAP[data.category] || data.category;
      const selectedTagsBn = selectedTags.map((tag) => TAG_BN_MAP[tag] || tag);

      const placeToSave: any = {
        name: data.nameBn,
        nameEn: data.nameEn,
        descriptionBn: data.descriptionBn,
        descriptionEn: data.descriptionEn,
        district: data.district,
        districtBn: selectedDistrictBn,
        division: data.division,
        country: 'Bangladesh',
        location: data.locationEn,
        locationBn: data.locationBn,
        latitude: parseFloat(data.latitude),
        longitude: parseFloat(data.longitude),
        category: data.category,
        categoryBn: selectedCategoryBn,
        historicalImportance: data.historicalImportance,
        historicalImportanceBn: data.historicalImportanceBn,
        constructionYear: data.constructionYear,
        constructionYearEn: data.constructionYearEn,
        conditionNotes: data.conditionNotes,
        conditionNotesEn: data.conditionNotesEn,
        images: [] as any[],
        sourceReferences: loadedPlace?.sourceReferences || [],
        status: loadedPlace?.status || 'verified',
        tags: selectedTags,
        tagsBn: selectedTagsBn,
        audioGuideUrl,
        audioGuideName,
        galleryImages,
        createdAt: loadedPlace?.createdAt || new Date().toISOString(),
      };

      if (isEdit && id) {
        placeToSave.id = id;
      }

      const originalModernImage = loadedPlace?.images?.find((img: any) => img.type === 'modern');
      const originalArchivalImage = loadedPlace?.images?.find((img: any) => img.type === 'archival');

      if (modernUrl) {
        placeToSave.images.push({ id: Date.now().toString(), url: modernUrl, type: 'modern' });
      } else if (isEdit && modernPhotoPreview) {
        placeToSave.images.push(originalModernImage && originalModernImage.url === modernPhotoPreview ? originalModernImage : { id: Date.now().toString(), url: modernPhotoPreview, type: 'modern' });
      }

      if (archivalUrl) {
        placeToSave.images.push({ id: (Date.now() + 1).toString(), url: archivalUrl, type: 'archival', year: data.archivalYear, yearEn: data.archivalYearEn });
      } else if (isEdit && archivalPhotoPreview) {
        placeToSave.images.push(originalArchivalImage && originalArchivalImage.url === archivalPhotoPreview 
          ? { ...originalArchivalImage, year: data.archivalYear, yearEn: data.archivalYearEn } 
          : { id: (Date.now() + 1).toString(), url: archivalPhotoPreview, type: 'archival', year: data.archivalYear, yearEn: data.archivalYearEn });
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
    if (step === 0) fieldsToValidate = ['nameBn', 'nameEn', 'constructionYear', 'constructionYearEn', 'category', 'district', 'descriptionBn', 'descriptionEn'];
    if (step === 1) fieldsToValidate = ['latitude', 'longitude', 'locationBn', 'locationEn'];
    if (step === 2) {
      // Require at least the modern photo (either new file or existing preview in edit mode)
      if (!modernPhotoFile && !modernPhotoPreview) {
        setPhotoError('A modern (current) photo is required.');
        return;
      }
      setPhotoError(null);
      fieldsToValidate = ['conditionNotes', 'conditionNotesEn'];
      const isValid = await trigger(fieldsToValidate as any);
      if (!isValid) return;
      setStep(s => s + 1);
      return;
    }
    const isValid = await trigger(fieldsToValidate as any);
    if (isValid) setStep(s => s + 1);
  };

  const handlePublish = handleSubmit(async (data) => {
    // Validate narrative fields before submitting
    const narrativeValid = await trigger(['historicalImportance', 'historicalImportanceBn']);
    if (!narrativeValid) return;
    if (selectedTags.length === 0) {
      setTagError('Please select at least one heritage tag.');
      return;
    }
    setTagError(null);
    await onSubmit(data);
  });

  const watchedLat = watch('latitude');
  const watchedLng = watch('longitude');
  const parsedLat = Number.parseFloat(watchedLat);
  const parsedLng = Number.parseFloat(watchedLng);
  const hasValidCoords = Number.isFinite(parsedLat) && Number.isFinite(parsedLng);
  const markerPosition: [number, number] = hasValidCoords
    ? [parsedLat, parsedLng]
    : [DEFAULT_LAT, DEFAULT_LNG];

  const handleMapPick = (lat: number, lng: number) => {
    setValue('latitude', lat.toFixed(6), { shouldValidate: true, shouldDirty: true });
    setValue('longitude', lng.toFixed(6), { shouldValidate: true, shouldDirty: true });
  };

  useEffect(() => {
    const query = locationSearch.trim();
    if (query.length < 3) {
      setLocationResults([]);
      setIsSearchingLocation(false);
      return;
    }

    const controller = new AbortController();
    const timeoutId = setTimeout(async () => {
      try {
        setIsSearchingLocation(true);
        const response = await fetch(
          `https://nominatim.openstreetmap.org/search?format=json&limit=6&countrycodes=bd&q=${encodeURIComponent(query)}`,
          {
            signal: controller.signal,
            headers: {
              Accept: 'application/json',
            },
          }
        );
        if (!response.ok) throw new Error('Failed to fetch locations');
        const results = await response.json();
        setLocationResults(Array.isArray(results) ? results : []);
      } catch (error: any) {
        if (error?.name !== 'AbortError') {
          console.error(error);
          setLocationResults([]);
        }
      } finally {
        setIsSearchingLocation(false);
      }
    }, 350);

    return () => {
      controller.abort();
      clearTimeout(timeoutId);
    };
  }, [locationSearch]);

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
                  <label className="form-label">Place Name (Bangla) <span>*</span></label>
                  <input {...register('nameBn', { required: 'Bangla name is required' })} className={`form-input ${errors.nameBn ? 'error' : ''}`} placeholder="উদা: কার্জন হল" />
                  {errors.nameBn && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.nameBn.message as string}</span>}
                </div>
                <div className="form-group">
                  <label className="form-label">Place Name (English) <span>*</span></label>
                  <input {...register('nameEn', { required: 'English name is required' })} className={`form-input ${errors.nameEn ? 'error' : ''}`} placeholder="e.g. Curzon Hall" />
                  {errors.nameEn && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.nameEn.message as string}</span>}
                </div>
              </div>
              <div className="form-grid-2" style={{ marginBottom: 16 }}>
                <div className="form-group">
                  <label className="form-label">Construction Year / Era (Bangla) <span>*</span></label>
                  <input {...register('constructionYear', { required: 'Bangla construction year is required' })} className={`form-input ${errors.constructionYear ? 'error' : ''}`} placeholder="উদা: ১৯০৪ বা ২০শ শতাব্দী" />
                  {errors.constructionYear && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.constructionYear.message as string}</span>}
                </div>
                <div className="form-group">
                  <label className="form-label">Construction Year / Era (English) <span>*</span></label>
                  <input {...register('constructionYearEn', { required: 'English construction year is required' })} className={`form-input ${errors.constructionYearEn ? 'error' : ''}`} placeholder="e.g. 1904 or 20th Century" />
                  {errors.constructionYearEn && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.constructionYearEn.message as string}</span>}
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
              <div className="form-grid-2" style={{ marginBottom: 16 }}>
                <div className="form-group">
                  <label className="form-label">Description in Bangla <span>*</span></label>
                  <textarea {...register('descriptionBn', { required: 'Bangla description is required' })} className={`form-input form-textarea ${errors.descriptionBn ? 'error' : ''}`} style={{ minHeight: 120 }} placeholder="কার্জন হল ঢাকা বিশ্ববিদ্যালয়ের বিজ্ঞান অনুষদের একটি ভবন..." />
                  {errors.descriptionBn && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.descriptionBn.message as string}</span>}
                </div>
                <div className="form-group">
                  <label className="form-label">Description in English <span>*</span></label>
                  <textarea {...register('descriptionEn', { required: 'English description is required' })} className={`form-input form-textarea ${errors.descriptionEn ? 'error' : ''}`} style={{ minHeight: 120 }} placeholder="Curzon Hall is a building of Dhaka University's science faculty..." />
                  {errors.descriptionEn && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.descriptionEn.message as string}</span>}
                </div>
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
            <div className="form-group" style={{ marginBottom: 14, position: 'relative', zIndex: 1200 }}>
              <label className="form-label">Search Location</label>
              <input
                value={locationSearch}
                onChange={(e) => setLocationSearch(e.target.value)}
                className="form-input"
                placeholder="Search place/address (e.g. Lalbagh Fort, Dhaka)"
              />
              {(isSearchingLocation || locationResults.length > 0) && (
                <div
                  style={{
                    position: 'absolute',
                    top: 'calc(100% + 4px)',
                    left: 0,
                    right: 0,
                    background: '#fff',
                    border: '1px solid var(--border)',
                    borderRadius: 'var(--radius)',
                    maxHeight: 240,
                    overflowY: 'auto',
                    zIndex: 1300,
                    boxShadow: 'var(--shadow-lg)',
                  }}
                >
                  {isSearchingLocation ? (
                    <div style={{ padding: '10px 12px', fontSize: 12, color: 'var(--text-muted)' }}>Searching...</div>
                  ) : (
                    locationResults.map((result) => (
                      <button
                        key={`${result.lat}-${result.lon}-${result.display_name}`}
                        type="button"
                        onClick={() => {
                          const lat = Number.parseFloat(result.lat);
                          const lng = Number.parseFloat(result.lon);
                          if (Number.isFinite(lat) && Number.isFinite(lng)) {
                            handleMapPick(lat, lng);
                            setValue('locationEn', result.display_name, { shouldValidate: true, shouldDirty: true });
                          }
                          setLocationSearch(result.display_name);
                          setLocationResults([]);
                        }}
                        style={{
                          width: '100%',
                          textAlign: 'left',
                          background: 'transparent',
                          border: 'none',
                          borderBottom: '1px solid var(--border-light)',
                          padding: '10px 12px',
                          cursor: 'pointer',
                          fontSize: 12.5,
                          color: 'var(--text-secondary)',
                        }}
                      >
                        {result.display_name}
                      </button>
                    ))
                  )}
                </div>
              )}
            </div>
            <div style={{ display: 'grid', gridTemplateColumns: '1fr 220px', gap: 16, alignItems: 'stretch' }}>
              <div>
                <div style={{ borderRadius: 'var(--radius-lg)', height: 'clamp(320px, 45vh, 520px)', overflow: 'hidden', border: '1px solid var(--border)', position: 'relative', zIndex: 1 }}>
                  <MapContainer
                    center={markerPosition}
                    zoom={13}
                    style={{ height: '100%', width: '100%' }}
                    scrollWheelZoom
                  >
                    <TileLayer
                      attribution='&copy; OpenStreetMap contributors'
                      url="https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png"
                    />
                    <RecenterMap center={markerPosition} />
                    <MapClickHandler onPick={handleMapPick} />
                    <Marker
                      position={markerPosition}
                      icon={leafletMarkerIcon}
                      draggable
                      eventHandlers={{
                        dragend: (event) => {
                          const latlng = event.target.getLatLng();
                          handleMapPick(latlng.lat, latlng.lng);
                        },
                      }}
                    />
                  </MapContainer>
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
            <div className="form-grid-2" style={{ marginTop: 20 }}>
              <div className="form-group">
                <label className="form-label">Location / Address (Bangla) <span>*</span></label>
                <input {...register('locationBn', { required: 'Bangla location is required' })} className={`form-input ${errors.locationBn ? 'error' : ''}`} placeholder="উদা: পুরান ঢাকা, বাংলাদেশ" />
                {errors.locationBn && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.locationBn.message as string}</span>}
              </div>
              <div className="form-group">
                <label className="form-label">Location / Address (English) <span>*</span></label>
                <input {...register('locationEn', { required: 'English location is required' })} className={`form-input ${errors.locationEn ? 'error' : ''}`} placeholder="e.g. Old Dhaka, Bangladesh" />
                {errors.locationEn && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.locationEn.message as string}</span>}
              </div>
            </div>
          </div>
        )}

        {step === 2 && (
          <div className="form-section">
            <div className="form-section-header">
              <div className="form-section-icon"><ImageIcon size={14} /></div>
              Media & Condition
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
                <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10, marginTop: 8 }}>
                  <input {...register('archivalYear')} className="form-input" placeholder="Year (Bangla, e.g. ১৯২০)" />
                  <input {...register('archivalYearEn')} className="form-input" placeholder="Year (English, e.g. 1920)" />
                </div>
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
                <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 10, marginTop: 8 }}>
                  <div className="form-group" style={{ marginBottom: 0 }}>
                    <input {...register('conditionNotes', { required: 'Bangla condition notes required' })} className={`form-input ${errors.conditionNotes ? 'error' : ''}`} placeholder="Condition (Bangla) *" />
                    {errors.conditionNotes && <span style={{ color: 'var(--danger)', fontSize: 10.5 }}>{errors.conditionNotes.message as string}</span>}
                  </div>
                  <div className="form-group" style={{ marginBottom: 0 }}>
                    <input {...register('conditionNotesEn', { required: 'English condition notes required' })} className={`form-input ${errors.conditionNotesEn ? 'error' : ''}`} placeholder="Condition (English) *" />
                    {errors.conditionNotesEn && <span style={{ color: 'var(--danger)', fontSize: 10.5 }}>{errors.conditionNotesEn.message as string}</span>}
                  </div>
                </div>
              </div>
            </div>
            <div className="form-grid-2" style={{ marginTop: 16 }}>
              <div>
                <div style={{ textAlign: 'left', marginBottom: 10, fontSize: 13, fontWeight: 600, color: 'var(--text-secondary)' }}>Audio Guide (Optional)</div>
                <div className="upload-zone" onClick={() => handleFileUpload('audio')} style={{ padding: '18px 16px' }}>
                  <div className="upload-zone-text">Click to upload audio</div>
                  <div className="upload-zone-sub">MP3, WAV, M4A supported</div>
                </div>
                {audioPreviewUrl && (
                  <div style={{ marginTop: 10 }}>
                    <div style={{ fontSize: 12, color: 'var(--text-secondary)', marginBottom: 6 }}>{audioFileName}</div>
                    <audio controls src={audioPreviewUrl} style={{ width: '100%' }} />
                    <button
                      type="button"
                      className="btn btn-secondary"
                      style={{ marginTop: 8 }}
                      onClick={() => {
                        setAudioFile(null);
                        setAudioPreviewUrl(null);
                        setAudioFileName('');
                      }}
                    >
                      Remove Audio
                    </button>
                  </div>
                )}
              </div>
              <div>
                <div style={{ textAlign: 'left', marginBottom: 10, fontSize: 13, fontWeight: 600, color: 'var(--text-secondary)' }}>Additional Images (Optional)</div>
                <div className="upload-zone" onClick={() => handleFileUpload('gallery')} style={{ padding: '18px 16px' }}>
                  <div className="upload-zone-text">Click to add more images</div>
                  <div className="upload-zone-sub">You can select multiple files</div>
                </div>
                {galleryItems.length > 0 && (
                  <div style={{ marginTop: 10, display: 'grid', gridTemplateColumns: 'repeat(3, minmax(0, 1fr))', gap: 8 }}>
                    {galleryItems.map((item, idx) => (
                      <div key={`${item.url}-${idx}`} style={{ position: 'relative' }}>
                        <img src={item.url} alt={`Gallery ${idx + 1}`} style={{ width: '100%', height: 82, objectFit: 'cover', borderRadius: 'var(--radius)', border: '1px solid var(--border)' }} />
                        <button
                          type="button"
                          className="btn-icon"
                          style={{ position: 'absolute', top: 4, right: 4, background: 'rgba(0,0,0,0.55)', color: '#fff', border: 'none' }}
                          onClick={() => setGalleryItems((prev) => prev.filter((_, i) => i !== idx))}
                        >
                          <X size={11} />
                        </button>
                      </div>
                    ))}
                  </div>
                )}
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
            <div className="form-grid-2" style={{ marginBottom: 16 }}>
              <div className="form-group">
                <label className="form-label">Historical Importance & Significance (Bangla) <span>*</span></label>
                <textarea
                  {...register('historicalImportanceBn', { required: 'Please describe the historical importance in Bangla.' })}
                  className={`form-input form-textarea ${errors.historicalImportanceBn ? 'error' : ''}`}
                  style={{ minHeight: 120 }}
                  placeholder="কেন এই স্থানটি জাতীয় পরিচয় বা স্থানীয় ঐতিহ্যের জন্য গুরুত্বপূর্ণ তা বর্ণনা করুন..."
                />
                {errors.historicalImportanceBn && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.historicalImportanceBn.message as string}</span>}
              </div>
              <div className="form-group">
                <label className="form-label">Historical Importance & Significance (English) <span>*</span></label>
                <textarea
                  {...register('historicalImportance', { required: 'Please describe the historical importance in English.' })}
                  className={`form-input form-textarea ${errors.historicalImportance ? 'error' : ''}`}
                  style={{ minHeight: 120 }}
                  placeholder="Describe why this place is important to the national identity or local heritage..."
                />
                {errors.historicalImportance && <span style={{ color: 'var(--danger)', fontSize: 11.5 }}>{errors.historicalImportance.message as string}</span>}
              </div>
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
