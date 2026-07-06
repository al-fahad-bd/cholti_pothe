import { useState, useMemo, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { Plus, Filter, Download, Printer, MapPin, Pencil, Trash2, CheckCircle, RefreshCw, AlertTriangle, Activity } from 'lucide-react';
import StatCard from '../../components/ui/StatCard';
import Badge from '../../components/ui/Badge';
import Pagination from '../../components/ui/Pagination';
import EmptyState from '../../components/ui/EmptyState';
import { placeStats } from '../../data/mockPlaces';
import { mockActivityLogs } from '../../data/mockActivity';
import { usePagination } from '../../hooks/usePagination';
import { useDebounce } from '../../hooks/useDebounce';
import type { HistoricalPlace } from '../../types';
import { deletePlace, getPlaces } from '../../services/placesService';
import { format } from 'date-fns';
import toast from 'react-hot-toast';
import Modal from '../../components/ui/Modal';
import { CircleMarker, MapContainer, TileLayer, Tooltip } from 'react-leaflet';

function timeAgo(iso: string) {
  const diff = Date.now() - new Date(iso).getTime();
  const h = Math.floor(diff / 3600000);
  const d = Math.floor(diff / 86400000);
  if (h < 24) return `${h} hour${h !== 1 ? 's' : ''} ago`;
  return `${d} day${d !== 1 ? 's' : ''} ago`;
}

export default function HistoricalPlacesPage() {
  const navigate = useNavigate();
  const [search, setSearch] = useState('');
  const [statusFilter, setStatusFilter] = useState<string>('all');
  const [places, setPlaces] = useState<HistoricalPlace[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [deleteTarget, setDeleteTarget] = useState<HistoricalPlace | null>(null);
  const [isDeleting, setIsDeleting] = useState(false);

  useEffect(() => {
    getPlaces().then((data) => {
      setPlaces(data);
      setIsLoading(false);
    }).catch((err) => {
      console.error(err);
      toast.error('Failed to fetch places');
      setIsLoading(false);
    });
  }, []);
  const debouncedSearch = useDebounce(search, 250);

  const filtered = useMemo(() => {
    return places.filter(p => {
      const searchLower = debouncedSearch.toLowerCase();
      const matchSearch = !debouncedSearch || 
        (p.nameEn || '').toLowerCase().includes(searchLower) || 
        (p.name || '').toLowerCase().includes(searchLower) || 
        (p.location || '').toLowerCase().includes(searchLower) ||
        (p.locationBn || '').toLowerCase().includes(searchLower);
      const matchStatus = statusFilter === 'all' || p.status === statusFilter;
      return matchSearch && matchStatus;
    });
  }, [places, debouncedSearch, statusFilter]);

  const { page, totalPages, paginated, goTo } = usePagination(filtered, 6);
  const districtDensity = useMemo(() => {
    const byDistrict = new Map<string, { count: number; latSum: number; lngSum: number; points: number }>();

    places.forEach((place) => {
      const districtName = (place.district || '').trim();
      if (!districtName) return;

      const existing = byDistrict.get(districtName) || { count: 0, latSum: 0, lngSum: 0, points: 0 };
      existing.count += 1;

      const lat = Number(place.latitude);
      const lng = Number(place.longitude);
      if (Number.isFinite(lat) && Number.isFinite(lng)) {
        existing.latSum += lat;
        existing.lngSum += lng;
        existing.points += 1;
      }
      byDistrict.set(districtName, existing);
    });

    return Array.from(byDistrict.entries())
      .map(([district, value]) => ({
        district,
        count: value.count,
        lat: value.points > 0 ? value.latSum / value.points : 23.685,
        lng: value.points > 0 ? value.lngSum / value.points : 90.3563,
      }))
      .sort((a, b) => b.count - a.count);
  }, [places]);
  const topDistrict = districtDensity[0];
  const minDistrictCount = districtDensity.length ? districtDensity[districtDensity.length - 1].count : 0;
  const maxDistrictCount = topDistrict?.count ?? 0;

  const handleDelete = async () => {
    if (!deleteTarget) return;
    setIsDeleting(true);
    try {
      await deletePlace(deleteTarget.id);
      setPlaces(prev => prev.filter(p => p.id !== deleteTarget.id));
      toast.success(`"${deleteTarget.nameEn || deleteTarget.name}" deleted successfully`);
      setDeleteTarget(null);
    } catch (err) {
      console.error(err);
      toast.error('Failed to delete place');
    } finally {
      setIsDeleting(false);
    }
  };

  return (
    <div>
      {/* Breadcrumb + Header */}
      <div className="page-header-breadcrumb" style={{ marginBottom: 8 }}>
        <a href="/">Console</a>
        <span>›</span>
        <span>Historical Places</span>
      </div>
      <div className="page-header">
        <div>
          <h1 className="page-title">Curated Heritage</h1>
          <p className="page-subtitle">Maintain the integrity of the Cholti Pothe database. Manage, verify, and monitor the status of all registered historical sites.</p>
        </div>
        <button className="btn btn-primary" onClick={() => navigate('/historical-places/new')}>
          <Plus size={14} /> Add New Historical Place
        </button>
      </div>

      {/* Stats */}
      <div className="stats-grid" style={{ marginBottom: 20 }}>
        <StatCard icon={<CheckCircle size={17} />} iconVariant="green" label="Total Verified" value={placeStats.totalVerified.toLocaleString()} delta="↑12%" deltaVariant="up" />
        <StatCard icon={<RefreshCw size={17} />} iconVariant="amber" label="Pending Approval" value={placeStats.pendingApproval} delta="5 Urgent" deltaVariant="urgent" />
        <StatCard icon={<AlertTriangle size={17} />} iconVariant="red" label="Flagged Items" value={String(placeStats.flaggedItems).padStart(2, '0')} delta="Action Req" deltaVariant="down" />
        <StatCard icon={<Activity size={17} />} iconVariant="sky" label="Sync Health" value={`${placeStats.syncHealth}%`} delta="Stable" deltaVariant="stable" />
      </div>

      {/* Table */}
      <div className="table-wrapper">
        <div className="table-toolbar">
          <div className="table-toolbar-left">
            <button className="btn btn-secondary btn-sm" onClick={() => setStatusFilter('all')}>
              <Filter size={12} /> Filter {statusFilter !== 'all' && `(${statusFilter})`}
            </button>
            <select
              className="form-input form-select"
              style={{ width: 'auto', padding: '6px 32px 6px 10px', fontSize: 12.5 }}
              value={statusFilter}
              onChange={e => { setStatusFilter(e.target.value); goTo(1); }}
            >
              <option value="all">All Status</option>
              <option value="verified">Verified</option>
              <option value="pending">Pending</option>
              <option value="flagged">Flagged</option>
              <option value="draft">Draft</option>
            </select>
            <input
              className="form-input"
              style={{ width: 200, fontSize: 12.5, padding: '6px 10px' }}
              placeholder="Search places…"
              value={search}
              onChange={e => { setSearch(e.target.value); goTo(1); }}
            />
          </div>
          <div className="table-toolbar-right">
            <button className="btn-icon" title="Download"><Download size={14} /></button>
            <button className="btn-icon" title="Print"><Printer size={14} /></button>
          </div>
        </div>

        {isLoading ? (
          <p style={{ padding: '32px', textAlign: 'center', color: 'var(--text-muted)' }}>Loading…</p>
        ) : paginated.length === 0 ? (
          <EmptyState title="No places found" sub="Try adjusting your filters or search query." />
        ) : (
          <table>
            <thead>
              <tr>
                <th>Place Name</th>
                <th>Location</th>
                <th>Date Added</th>
                <th>Status</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              {paginated.map(place => (
                <tr key={place.id}>
                  <td>
                    <div className="place-cell">
                      {Array.isArray(place.images) && place.images.length > 0 && place.images[0]?.url ? (
                        <img src={place.images[0].url} alt={place.nameEn || 'Place'} className="place-thumb" />
                      ) : (
                        <div className="place-thumb-placeholder">🏛</div>
                      )}
                      <div>
                        <div className="place-name">{place.nameEn || place.name || 'Unknown'}</div>
                        <div className="place-id">ID: {place.placeId || place.id}</div>
                      </div>
                    </div>
                  </td>
                  <td>
                    <div className="location-cell">
                      <MapPin size={12} color="var(--text-muted)" />
                      {place.location || 'Unknown Location'}
                    </div>
                  </td>
                  <td style={{ color: 'var(--text-secondary)', fontSize: 13 }}>
                    {(() => {
                      if (!place.createdAt) return 'N/A';
                      try {
                        let dateObj = new Date();
                        if (typeof place.createdAt === 'string' || typeof place.createdAt === 'number') {
                          dateObj = new Date(place.createdAt);
                        } else if ((place.createdAt as any).toDate) {
                          dateObj = (place.createdAt as any).toDate();
                        }
                        if (isNaN(dateObj.getTime())) return 'Invalid Date';
                        return format(dateObj, 'dd MMM, yyyy');
                      } catch (e) {
                        return 'N/A';
                      }
                    })()}
                  </td>
                  <td><Badge status={place.status} /></td>
                  <td>
                    <div style={{ display: 'flex', gap: 6 }}>
                      <button className="btn-icon" title="Edit" onClick={() => navigate(`/historical-places/${place.id}/edit`)}>
                        <Pencil size={13} />
                      </button>
                      <button className="btn-icon" title="Delete" style={{ color: 'var(--danger)' }} onClick={() => setDeleteTarget(place)}>
                        <Trash2 size={13} />
                      </button>
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        )}

        <div className="table-footer">
          <span className="table-footer-text">Showing {Math.min((page - 1) * 6 + 1, filtered.length)}–{Math.min(page * 6, filtered.length)} of {filtered.length.toLocaleString()} places</span>
          <Pagination page={page} totalPages={totalPages} onGoTo={goTo} />
        </div>
      </div>

      {/* Bottom panels */}
      <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 20, marginTop: 20 }}>
        {/* Geographical Density */}
        <div className="card">
          <div className="card-header">
            <span className="card-title-sm">Geographical Density</span>
            <div style={{ display: 'flex', gap: 12, fontSize: 11, color: 'var(--text-muted)' }}>
              <span style={{ display: 'flex', alignItems: 'center', gap: 4 }}>
                <span style={{ width: 8, height: 8, borderRadius: '50%', background: 'var(--success)', display: 'inline-block' }} /> HIGH
              </span>
              <span style={{ display: 'flex', alignItems: 'center', gap: 4 }}>
                <span style={{ width: 8, height: 8, borderRadius: '50%', background: 'var(--danger)', display: 'inline-block' }} /> LOW
              </span>
            </div>
          </div>
          <div style={{ background: 'var(--bg)', borderRadius: 'var(--radius)', height: 220, overflow: 'hidden', border: '1px solid var(--border)' }}>
            <MapContainer
              center={[23.685, 90.3563]}
              zoom={6}
              minZoom={5}
              maxZoom={12}
              style={{ height: '100%', width: '100%' }}
              scrollWheelZoom
            >
              <TileLayer
                attribution='&copy; OpenStreetMap contributors'
                url="https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png"
              />
              {districtDensity.map((d) => {
                const isHighDensity = d.count === maxDistrictCount;
                const isLowDensity = d.count === minDistrictCount;
                const radius = Math.min(6 + d.count * 2, 24);
                return (
                  <CircleMarker
                    key={d.district}
                    center={[d.lat, d.lng]}
                    radius={radius}
                    pathOptions={{
                      color: isHighDensity ? '#166534' : isLowDensity ? '#b91c1c' : '#92400e',
                      fillColor: isHighDensity ? '#22c55e' : isLowDensity ? '#ef4444' : '#f59e0b',
                      fillOpacity: 0.5,
                      weight: 1.5,
                    }}
                  >
                    <Tooltip direction="top">
                      {d.district}: {d.count} place{d.count > 1 ? 's' : ''}
                    </Tooltip>
                  </CircleMarker>
                );
              })}
            </MapContainer>
          </div>
          <div style={{ background: 'var(--primary-light)', borderRadius: 'var(--radius)', padding: '10px 14px', marginTop: 10 }}>
            <div style={{ fontSize: 11, color: 'var(--primary)', fontWeight: 600 }}>Regional Insight</div>
            <div style={{ fontSize: 12.5, color: 'var(--text-secondary)', marginTop: 2 }}>
              Highest concentration currently in <strong>{topDistrict?.district || 'N/A'}</strong>
              {topDistrict ? ` (${topDistrict.count} place${topDistrict.count > 1 ? 's' : ''})` : ''}.
            </div>
          </div>
        </div>

        {/* System Logs */}
        <div className="card">
          <div className="card-header">
            <span className="card-title-sm">System Logs</span>
          </div>
          <div className="activity-list">
            {mockActivityLogs.slice(0, 4).map(log => (
              <div key={log.id} className="activity-item">
                <div className={`activity-icon ${log.type}`} style={{ width: 28, height: 28 }}>
                  <Activity size={12} />
                </div>
                <div style={{ flex: 1, minWidth: 0 }}>
                  <div style={{ fontSize: 12.5, color: 'var(--text-primary)', lineHeight: 1.5 }}>{log.description}</div>
                  <div className="activity-time">{timeAgo(log.timestamp)}</div>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>

      <Modal
        open={Boolean(deleteTarget)}
        onClose={() => {
          if (isDeleting) return;
          setDeleteTarget(null);
        }}
        title="Delete Historical Place"
        size="sm"
        footer={(
          <>
            <button className="btn btn-secondary" onClick={() => setDeleteTarget(null)} disabled={isDeleting}>
              Cancel
            </button>
            <button className="btn btn-danger" onClick={handleDelete} disabled={isDeleting}>
              {isDeleting ? 'Deleting...' : 'Delete'}
            </button>
          </>
        )}
      >
        <p style={{ margin: 0, color: 'var(--text-secondary)', lineHeight: 1.6 }}>
          Are you sure you want to delete{' '}
          <strong style={{ color: 'var(--text-primary)' }}>
            {deleteTarget?.nameEn || deleteTarget?.name || 'this place'}
          </strong>
          ? This action cannot be undone.
        </p>
      </Modal>
    </div>
  );
}
