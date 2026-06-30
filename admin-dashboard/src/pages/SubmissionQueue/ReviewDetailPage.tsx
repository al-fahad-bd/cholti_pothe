import { useState } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { ArrowLeft, Check, X, RotateCcw, MapPin, Calendar, MessageSquare } from 'lucide-react';
import { mockSubmissions } from '../../data/mockSubmissions';
import Badge from '../../components/ui/Badge';
import { CategoryBadge } from '../../components/ui/Badge';
import Avatar from '../../components/ui/Avatar';
import { format } from 'date-fns';
import toast from 'react-hot-toast';

export default function ReviewDetailPage() {
  const { id } = useParams();
  const navigate = useNavigate();
  const [note, setNote] = useState('');
  const sub = mockSubmissions.find(s => s.id === id);

  if (!sub) return (
    <div style={{ textAlign: 'center', padding: 60 }}>
      <div style={{ fontSize: 15, fontWeight: 600, color: 'var(--text-secondary)' }}>Submission not found.</div>
      <button className="btn btn-primary" style={{ marginTop: 16 }} onClick={() => navigate('/submission-queue')}>Back to Queue</button>
    </div>
  );

  const handleAction = (action: 'approve' | 'reject' | 'request_changes') => {
    const msgs = { approve: '✅ Submission approved!', reject: '❌ Submission rejected.', request_changes: '🔄 Changes requested.' };
    toast.success(msgs[action]);
    navigate('/submission-queue');
  };

  return (
    <div>
      {/* Header */}
      <div style={{ marginBottom: 24 }}>
        <button className="btn btn-ghost btn-sm" style={{ marginBottom: 12 }} onClick={() => navigate('/submission-queue')}>
          <ArrowLeft size={14} /> Back to Queue
        </button>
        <div className="page-header">
          <div>
            <h1 className="page-title">{sub.placeName}</h1>
            <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginTop: 8 }}>
              <Badge status={sub.status} />
              <CategoryBadge category={sub.categoryLabel} />
              <span className={`priority-dot ${sub.priority}`}>{sub.priority.charAt(0).toUpperCase() + sub.priority.slice(1)} Priority</span>
            </div>
          </div>
          {/* Action Buttons */}
          <div className="review-actions">
            <button className="btn btn-success" onClick={() => handleAction('approve')}>
              <Check size={14} /> Approve
            </button>
            <button className="btn btn-warning" onClick={() => handleAction('request_changes')}>
              <RotateCcw size={14} /> Request Changes
            </button>
            <button className="btn btn-danger" onClick={() => handleAction('reject')}>
              <X size={14} /> Reject
            </button>
          </div>
        </div>
      </div>

      <div className="review-grid">
        {/* Left: Main content */}
        <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
          {/* Place Info */}
          <div className="card">
            <div className="card-header"><span className="card-title">Submission Details</span></div>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 14 }}>
              <div>
                <div style={{ fontSize: 12, fontWeight: 600, color: 'var(--text-muted)', textTransform: 'uppercase', letterSpacing: '0.5px', marginBottom: 4 }}>Place Name</div>
                <div style={{ fontSize: 15, fontWeight: 700 }}>{sub.placeName}</div>
              </div>
              <div>
                <div style={{ fontSize: 12, fontWeight: 600, color: 'var(--text-muted)', textTransform: 'uppercase', letterSpacing: '0.5px', marginBottom: 4 }}>Description</div>
                <div style={{ fontSize: 13.5, color: 'var(--text-secondary)', lineHeight: 1.7 }}>{sub.placeDescription}</div>
              </div>
              <div className="form-grid-2">
                <div>
                  <div style={{ fontSize: 12, fontWeight: 600, color: 'var(--text-muted)', textTransform: 'uppercase', letterSpacing: '0.5px', marginBottom: 4 }}>Location</div>
                  <div style={{ display: 'flex', alignItems: 'center', gap: 5, fontSize: 13.5 }}>
                    <MapPin size={13} color="var(--text-muted)" />{sub.location}
                  </div>
                </div>
                <div>
                  <div style={{ fontSize: 12, fontWeight: 600, color: 'var(--text-muted)', textTransform: 'uppercase', letterSpacing: '0.5px', marginBottom: 4 }}>Coordinates</div>
                  <div style={{ fontSize: 13, color: 'var(--text-secondary)' }}>{sub.latitude}, {sub.longitude}</div>
                </div>
                <div>
                  <div style={{ fontSize: 12, fontWeight: 600, color: 'var(--text-muted)', textTransform: 'uppercase', letterSpacing: '0.5px', marginBottom: 4 }}>District</div>
                  <div style={{ fontSize: 13.5 }}>{sub.district}, {sub.division}</div>
                </div>
                <div>
                  <div style={{ fontSize: 12, fontWeight: 600, color: 'var(--text-muted)', textTransform: 'uppercase', letterSpacing: '0.5px', marginBottom: 4 }}>Category</div>
                  <CategoryBadge category={sub.categoryLabel} />
                </div>
              </div>
            </div>
          </div>

          {/* Images */}
          {sub.images.length > 0 && (
            <div className="card">
              <div className="card-header"><span className="card-title">Uploaded Images</span></div>
              <div className="image-gallery">
                {sub.images.map(img => (
                  <img key={img.id} src={img.url} alt={img.caption || 'Submission image'} />
                ))}
              </div>
            </div>
          )}

          {/* Moderator Notes */}
          <div className="card">
            <div className="card-header">
              <span className="card-title">Add Moderator Note</span>
              <MessageSquare size={15} color="var(--text-muted)" />
            </div>
            <textarea
              className="form-input form-textarea"
              placeholder="Add internal notes visible only to moderators..."
              value={note}
              onChange={e => setNote(e.target.value)}
              style={{ minHeight: 100 }}
            />
            <div style={{ display: 'flex', justifyContent: 'flex-end', marginTop: 10 }}>
              <button className="btn btn-secondary btn-sm" onClick={() => { toast.success('Note saved!'); setNote(''); }}>
                Save Note
              </button>
            </div>
          </div>
        </div>

        {/* Right: Sidebar */}
        <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
          {/* Contributor details */}
          <div className="card">
            <div className="card-header"><span className="card-title-sm">Contributor</span></div>
            <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 16 }}>
              <Avatar name={sub.contributor.name} initials={sub.contributor.initials} color={sub.contributor.color} size="lg" />
              <div>
                <div style={{ fontWeight: 700, fontSize: 14 }}>{sub.contributor.name}</div>
                <div style={{ fontSize: 12, color: 'var(--text-muted)' }}>{sub.contributor.role}</div>
                <div style={{ fontSize: 12, color: 'var(--primary)' }}>@{sub.contributor.username}</div>
              </div>
            </div>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
              {[
                { label: 'Total Submissions', value: sub.contributor.totalSubmissions },
                { label: 'Approved', value: sub.contributor.approvedSubmissions },
                { label: 'Approval Rate', value: `${Math.round(sub.contributor.approvedSubmissions / Math.max(1, sub.contributor.totalSubmissions) * 100)}%` },
              ].map(stat => (
                <div key={stat.label} style={{ display: 'flex', justifyContent: 'space-between', padding: '7px 0', borderBottom: '1px solid var(--border-light)' }}>
                  <span style={{ fontSize: 12.5, color: 'var(--text-muted)' }}>{stat.label}</span>
                  <span style={{ fontSize: 13, fontWeight: 600 }}>{stat.value}</span>
                </div>
              ))}
            </div>
          </div>

          {/* Submission timeline */}
          <div className="card">
            <div className="card-header"><span className="card-title-sm">Timeline</span></div>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
              <div style={{ display: 'flex', gap: 10 }}>
                <div style={{ width: 28, height: 28, borderRadius: '50%', background: 'var(--primary-light)', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
                  <Calendar size={12} color="var(--primary)" />
                </div>
                <div>
                  <div style={{ fontSize: 12.5, fontWeight: 600 }}>Submitted</div>
                  <div style={{ fontSize: 11.5, color: 'var(--text-muted)' }}>{format(new Date(sub.submittedAt), 'dd MMM yyyy, HH:mm')}</div>
                </div>
              </div>
              {sub.reviewNotes.map(n => (
                <div key={n.id} style={{ display: 'flex', gap: 10 }}>
                  <div style={{ width: 28, height: 28, borderRadius: '50%', background: 'var(--warning-light)', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
                    <MessageSquare size={12} color="var(--warning)" />
                  </div>
                  <div>
                    <div style={{ fontSize: 12.5, fontWeight: 600 }}>{n.reviewerName}</div>
                    <div style={{ fontSize: 11.5, color: 'var(--text-secondary)', lineHeight: 1.5 }}>{n.note}</div>
                    <div style={{ fontSize: 11, color: 'var(--text-muted)' }}>{format(new Date(n.createdAt), 'dd MMM yyyy')}</div>
                  </div>
                </div>
              ))}
              {sub.reviewedAt && (
                <div style={{ display: 'flex', gap: 10 }}>
                  <div style={{ width: 28, height: 28, borderRadius: '50%', background: sub.status === 'approved' ? 'var(--success-light)' : 'var(--danger-light)', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}>
                    {sub.status === 'approved' ? <Check size={12} color="var(--success)" /> : <X size={12} color="var(--danger)" />}
                  </div>
                  <div>
                    <div style={{ fontSize: 12.5, fontWeight: 600 }}>{sub.status === 'approved' ? 'Approved' : 'Rejected'} by {sub.reviewedBy}</div>
                    <div style={{ fontSize: 11.5, color: 'var(--text-muted)' }}>{format(new Date(sub.reviewedAt), 'dd MMM yyyy')}</div>
                  </div>
                </div>
              )}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
