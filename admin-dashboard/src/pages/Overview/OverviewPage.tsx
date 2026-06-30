import { useNavigate } from 'react-router-dom';
import { LayoutDashboard, Users, AlertTriangle, Bell, Plus, Pencil, Eye, FileText, BarChart2, FileSearch } from 'lucide-react';
import StatCard from '../../components/ui/StatCard';
import Badge from '../../components/ui/Badge';
import AreaChartComponent from '../../components/charts/AreaChart';
import DonutChart from '../../components/charts/DonutChart';
import { dashboardStats, mockActivityLogs, monthlySubmissions, categoryDistribution } from '../../data/mockActivity';
import { mockPlaces } from '../../data/mockPlaces';
import type { HistoricalPlace } from '../../types';


function timeAgo(iso: string) {
  const diff = Date.now() - new Date(iso).getTime();
  const h = Math.floor(diff / 3600000);
  const d = Math.floor(diff / 86400000);
  if (h < 24) return `${h} hour${h !== 1 ? 's' : ''} ago`;
  return `${d} day${d !== 1 ? 's' : ''} ago`;
}

const activityIconMap: Record<string, React.ReactNode> = {
  verify: <LayoutDashboard size={13} />,
  flag: <AlertTriangle size={13} />,
  update: <Pencil size={13} />,
  approve: <LayoutDashboard size={13} />,
  reject: <AlertTriangle size={13} />,
  register: <Users size={13} />,
  create: <Plus size={13} />,
  delete: <AlertTriangle size={13} />,
};

export default function OverviewPage() {
  const navigate = useNavigate();
  const recentPlaces = mockPlaces.slice(0, 3);

  return (
    <div>
      {/* Page Header */}
      <div className="page-header">
        <div className="page-header-left">
          <h1 className="page-title">System Overview</h1>
          <p className="page-subtitle">Real-time performance metrics and administrative priorities.</p>
        </div>
        <div className="page-header-status">
          <span className="status-dot green" />
          <span style={{ color: 'var(--text-secondary)', fontSize: 13 }}>Server Status</span>
          <span style={{ color: 'var(--success)', fontWeight: 700 }}>Optimal</span>
        </div>
      </div>

      {/* Stat Cards */}
      <div className="stats-grid" style={{ marginBottom: 24 }}>
        <StatCard icon={<LayoutDashboard size={18} />} iconVariant="purple" label="Total Places" value={dashboardStats.totalPlaces.toLocaleString()} delta={dashboardStats.totalPlacesDelta} deltaVariant="up" />
        <StatCard icon={<Users size={18} />} iconVariant="green" label="Active Users" value={`${(dashboardStats.activeUsers / 1000).toFixed(1)}k`} delta={dashboardStats.activeUsersDelta} deltaVariant="up" />
        <StatCard icon={<AlertTriangle size={18} />} iconVariant="red" label="Pending Review" value={dashboardStats.pendingReview} delta="Urgent" deltaVariant="urgent" />
        <StatCard icon={<Bell size={18} />} iconVariant="amber" label="System Alerts" value={String(dashboardStats.systemAlerts).padStart(2, '0')} delta="Stable" deltaVariant="stable" />
      </div>

      {/* Main Grid */}
      <div className="overview-grid">
        {/* Left column */}
        <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
          {/* Historical Places mini-table */}
          <div className="table-wrapper">
            <div className="table-toolbar">
              <span className="card-title">Historical Places Management</span>
              <button className="btn btn-primary btn-sm" onClick={() => navigate('/historical-places/new')}>
                <Plus size={13} /> Add New Place
              </button>
            </div>
            <table>
              <thead>
                <tr>
                  <th>Place Name</th>
                  <th>Location</th>
                  <th>Status</th>
                  <th>Verification</th>
                  <th>Actions</th>
                </tr>
              </thead>
              <tbody>
                {recentPlaces.map((place: HistoricalPlace) => (
                  <tr key={place.id}>
                    <td><span style={{ fontWeight: 600 }}>{place.nameEn}</span></td>
                    <td style={{ color: 'var(--text-secondary)', fontSize: 13 }}>{place.district}, BD</td>
                    <td><Badge status={place.status === 'verified' ? 'published' : place.status} /></td>
                    <td>
                      <span className={`priority-dot ${place.status === 'verified' ? 'low' : 'medium'}`}>
                        {place.status === 'verified' ? 'Verified' : 'In Review'}
                      </span>
                    </td>
                    <td>
                      <div style={{ display: 'flex', gap: 6 }}>
                        <button className="btn-icon" title="Edit" onClick={() => navigate(`/historical-places/${place.id}/edit`)}><Pencil size={13} /></button>
                        <button className="btn-icon" title="View" onClick={() => navigate('/historical-places')}><Eye size={13} /></button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
            <div className="table-footer">
              <span className="table-footer-text">Showing 3 of 1,284 places</span>
              <div style={{ display: 'flex', gap: 16 }}>
                <button className="btn btn-ghost btn-sm" onClick={() => navigate('/submission-queue')}>View Review Queue</button>
                <button className="btn btn-ghost btn-sm" onClick={() => navigate('/historical-places')}>Full Database</button>
              </div>
            </div>
          </div>

          {/* Charts Row */}
          <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 16 }}>
            <div className="card">
              <div className="card-header">
                <span className="card-title-sm">Submission Trends</span>
                <BarChart2 size={15} color="var(--text-muted)" />
              </div>
              <AreaChartComponent data={monthlySubmissions} />
            </div>
            <div className="card">
              <div className="card-header">
                <span className="card-title-sm">Category Distribution</span>
                <FileSearch size={15} color="var(--text-muted)" />
              </div>
              <DonutChart data={categoryDistribution} />
            </div>
          </div>

          {/* Recent Moderation Activity */}
          <div className="card">
            <div className="card-header">
              <span className="card-title">Recent Moderation Activity</span>
            </div>
            <div className="activity-list">
              {mockActivityLogs.slice(0, 5).map(log => (
                <div key={log.id} className="activity-item">
                  <div className={`activity-icon ${log.type}`}>
                    {activityIconMap[log.type]}
                  </div>
                  <div style={{ flex: 1, minWidth: 0 }}>
                    <div className="activity-desc" dangerouslySetInnerHTML={{ __html: log.description.replace(log.subject, `<strong>${log.subject}</strong>`) }} />
                    <div className="activity-time">{timeAgo(log.timestamp)}</div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>

        {/* Right column */}
        <div className="overview-right">
          {/* User Management panel */}
          <div className="card">
            <div className="card-header">
              <span className="card-title-sm">User Management</span>
              <Users size={16} color="var(--text-muted)" />
            </div>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', background: 'var(--bg)', borderRadius: 'var(--radius)', padding: '10px 12px' }}>
                <div>
                  <div style={{ fontSize: 12.5, fontWeight: 600 }}>New Registrations</div>
                  <div style={{ fontSize: 11, color: 'var(--text-muted)' }}>Last 24h</div>
                </div>
                <span style={{ fontSize: 22, fontWeight: 800, color: 'var(--primary)' }}>{dashboardStats.newRegistrations24h}</span>
              </div>
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', background: 'var(--bg)', borderRadius: 'var(--radius)', padding: '10px 12px' }}>
                <div>
                  <div style={{ fontSize: 12.5, fontWeight: 600 }}>Flagged Users</div>
                  <div style={{ fontSize: 11, color: 'var(--text-muted)' }}>Moderation required</div>
                </div>
                <span style={{ fontSize: 22, fontWeight: 800, color: 'var(--danger)' }}>{String(dashboardStats.flaggedUsers).padStart(2, '0')}</span>
              </div>
              <button className="btn btn-secondary" style={{ width: '100%' }} onClick={() => navigate('/users')}>
                Manage All Users
              </button>
            </div>
          </div>

          {/* Reports & Data */}
          <div className="card">
            <div className="card-header">
              <span className="card-title-sm">Reports & Data</span>
              <BarChart2 size={15} color="var(--text-muted)" />
            </div>
            <div className="report-list">
              {[
                { name: 'Monthly Growth Report (Oct)', type: 'PDF' },
                { name: 'Engagement Analysis v2.4', type: 'XLSX' },
                { name: 'Site Performance Audit', type: 'PDF' },
              ].map((r, i) => (
                <div key={i} className="report-item">
                  <div className="report-item-info">
                    <FileText size={14} color="var(--text-muted)" />
                    <span className="report-item-name">{r.name}</span>
                  </div>
                  <span className={`report-badge ${r.type.toLowerCase()}`}>{r.type}</span>
                </div>
              ))}
              <button className="btn btn-secondary" style={{ width: '100%', marginTop: 4 }}>
                Generate New Report
              </button>
            </div>
          </div>

          {/* Heritage banner */}
          <div style={{
            borderRadius: 'var(--radius-lg)',
            overflow: 'hidden',
            position: 'relative',
            height: 120,
            background: 'linear-gradient(135deg, #1e293b 0%, #374151 100%)',
          }}>
            <img
              src="https://images.unsplash.com/photo-1564507592333-c60657eea523?w=400&q=80"
              alt="Heritage"
              style={{ width: '100%', height: '100%', objectFit: 'cover', opacity: 0.5, position: 'absolute', inset: 0 }}
            />
            <div style={{ position: 'absolute', inset: 0, display: 'flex', alignItems: 'flex-end', padding: 14 }}>
              <span style={{ color: '#fff', fontWeight: 700, fontSize: 13.5, textShadow: '0 1px 4px rgba(0,0,0,0.5)' }}>
                Curating History for Tomorrow
              </span>
            </div>
          </div>
        </div>
      </div>

      {/* Footer */}
      <div style={{ borderTop: '1px solid var(--border)', marginTop: 32, paddingTop: 16, display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <span style={{ fontSize: 12, color: 'var(--text-muted)' }}>© 2024 Cholti Pothe Administration Platform. v3.4.1-stable</span>
        <div style={{ display: 'flex', gap: 20 }}>
          {['System Log', 'API Documentation', 'Terms of Service'].map(l => (
            <span key={l} style={{ fontSize: 12, color: 'var(--text-muted)', cursor: 'pointer' }}>{l}</span>
          ))}
        </div>
      </div>
    </div>
  );
}
