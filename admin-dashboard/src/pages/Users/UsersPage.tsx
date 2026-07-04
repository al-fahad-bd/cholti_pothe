import { useState, useMemo, useEffect } from 'react';
import { Filter, UserPlus, MoreHorizontal } from 'lucide-react';
import StatCard from '../../components/ui/StatCard';
import Badge from '../../components/ui/Badge';
import Avatar from '../../components/ui/Avatar';
import Pagination from '../../components/ui/Pagination';
import { userStats } from '../../data/mockUsers';
import { usePagination } from '../../hooks/usePagination';
import { useDebounce } from '../../hooks/useDebounce';
import { format } from 'date-fns';
import { Users, Activity, TrendingUp, Clock } from 'lucide-react';
import toast from 'react-hot-toast';
import { getUsers } from '../../services/usersService';
import type { User } from '../../types';

const ROWS_OPTIONS = [5, 10, 20];

export default function UsersPage() {
  const [search, setSearch] = useState('');
  const [statusFilter, setStatusFilter] = useState('all');
  const [rowsPerPage, setRowsPerPage] = useState(5);
  const [users, setUsers] = useState<User[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  
  useEffect(() => {
    getUsers().then(data => {
      setUsers(data);
      setIsLoading(false);
    }).catch(err => {
      console.error(err);
      toast.error('Failed to fetch users');
      setIsLoading(false);
    });
  }, []);

  const debounced = useDebounce(search, 250);

  const filtered = useMemo(() => users.filter(u => {
    const matchSearch = !debounced ||
      u.name?.toLowerCase().includes(debounced.toLowerCase()) ||
      u.username?.toLowerCase().includes(debounced.toLowerCase()) ||
      u.email?.toLowerCase().includes(debounced.toLowerCase());
    const matchStatus = statusFilter === 'all' || u.status === statusFilter;
    return matchSearch && matchStatus;
  }), [users, debounced, statusFilter]);

  const { page, totalPages, paginated, goTo } = usePagination(filtered, rowsPerPage);

  return (
    <div>
      <div className="page-header">
        <div>
          <h1 className="page-title">User Management</h1>
          <p className="page-subtitle">Review, moderate, and manage roles for all active system accounts.</p>
        </div>
        <div style={{ display: 'flex', gap: 10 }}>
          <button className="btn btn-secondary"><Filter size={14} /> Filter Views</button>
          <button className="btn btn-primary" onClick={() => toast.success('Invite sent!')}><UserPlus size={14} /> Invite User</button>
        </div>
      </div>

      {/* Stats */}
      <div className="stats-grid" style={{ marginBottom: 20 }}>
        <StatCard icon={<Users size={17} />} iconVariant="purple" label="Total Registrations" value={userStats.totalRegistrations.toLocaleString()} delta="+12% from last month" deltaVariant="up" />
        <StatCard icon={<Activity size={17} />} iconVariant="green" label="Active Sessions" value={userStats.activeSessions.toLocaleString()} sub="Real-time health: Optimal" />
        <StatCard icon={<TrendingUp size={17} />} iconVariant="sky" label="Premium Conversion" value={`${userStats.premiumConversion}%`} />
        <StatCard icon={<Clock size={17} />} iconVariant="amber" label="Avg. Engagement" value={userStats.avgEngagement} sub="Per unique visitor / daily" />
      </div>

      {/* Table */}
      <div className="table-wrapper">
        <div className="table-toolbar">
          <div className="table-toolbar-left">
            <span style={{ fontSize: 13, color: 'var(--text-secondary)', fontWeight: 500 }}>
              Showing {Math.min((page-1)*rowsPerPage+1, filtered.length)}–{Math.min(page*rowsPerPage, filtered.length)} of {filtered.length.toLocaleString()} Users
            </span>
          </div>
          <div className="table-toolbar-right">
            <input
              className="form-input"
              style={{ width: 200, fontSize: 12.5, padding: '6px 10px' }}
              placeholder="Search users…"
              value={search}
              onChange={e => { setSearch(e.target.value); goTo(1); }}
            />
            <select
              className="form-input form-select"
              style={{ width: 'auto', padding: '6px 32px 6px 10px', fontSize: 12.5 }}
              value={statusFilter}
              onChange={e => { setStatusFilter(e.target.value); goTo(1); }}
            >
              <option value="all">All Status</option>
              <option value="active">Active</option>
              <option value="banned">Banned</option>
              <option value="pending">Pending</option>
              <option value="suspended">Suspended</option>
            </select>
            <div style={{ display: 'flex', alignItems: 'center', gap: 6 }}>
              <span style={{ fontSize: 12, color: 'var(--text-muted)' }}>Rows per page:</span>
              <select
                className="form-input form-select"
                style={{ width: 64, padding: '5px 24px 5px 8px', fontSize: 12 }}
                value={rowsPerPage}
                onChange={e => { setRowsPerPage(Number(e.target.value)); goTo(1); }}
              >
                {ROWS_OPTIONS.map(o => <option key={o} value={o}>{o}</option>)}
              </select>
            </div>
          </div>
        </div>

        {isLoading ? (
          <p style={{ padding: '32px', textAlign: 'center', color: 'var(--text-muted)' }}>Loading users…</p>
        ) : (
          <table>
            <thead>
              <tr>
                <th>Profile</th>
                <th>Name</th>
                <th>Username</th>
                <th>Join Date</th>
                <th>Status</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              {paginated.map(user => (
                <tr key={user.id}>
                  <td>
                    <Avatar name={user.name} avatarUrl={user.avatarUrl} initials={user.initials} color={user.color} size="md" />
                  </td>
                  <td>
                    <div style={{ fontWeight: 600, fontSize: 13.5 }}>{user.name}</div>
                    <div style={{ fontSize: 11.5, color: 'var(--text-muted)' }}>{user.email}</div>
                  </td>
                  <td style={{ color: 'var(--primary)', fontWeight: 500, fontSize: 13 }}>@{user.username}</td>
                  <td style={{ color: 'var(--text-secondary)', fontSize: 13 }}>
                    {format(new Date(user.joinDate), 'MMM dd, yyyy')}
                  </td>
                  <td><Badge status={user.status} /></td>
                  <td>
                    <button className="btn-icon" title="More actions">
                      <MoreHorizontal size={15} />
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        )}

        <div className="table-footer">
          <span className="table-footer-text">Page {page} of {totalPages}</span>
          <Pagination page={page} totalPages={totalPages} onGoTo={goTo} />
        </div>
      </div>
    </div>
  );
}
