import { NavLink, useNavigate } from 'react-router-dom';
import {
  LayoutDashboard, MapPin, Users, Settings, ListChecks,
  HelpCircle, LogOut,
} from 'lucide-react';

const navItems = [
  { to: '/', icon: LayoutDashboard, label: 'Overview' },
  { to: '/historical-places', icon: MapPin, label: 'Historical Places' },
  { to: '/users', icon: Users, label: 'Users' },
  { to: '/settings', icon: Settings, label: 'Settings' },
];

export default function Sidebar() {
  const navigate = useNavigate();

  return (
    <aside className="sidebar">
      {/* Logo */}
      <div className="sidebar-logo">
        <div className="sidebar-logo-name">Cholti Pothe</div>
        <div className="sidebar-logo-sub">Admin Console</div>
      </div>

      {/* Navigation */}
      <nav className="sidebar-nav">
        {navItems.map(({ to, icon: Icon, label }) => (
          <NavLink
            key={to}
            to={to}
            end={to === '/'}
            className={({ isActive }) => `nav-item ${isActive ? 'active' : ''}`}
          >
            <Icon size={16} />
            {label}
          </NavLink>
        ))}
      </nav>

      {/* Manage Queue CTA */}
      <div className="sidebar-cta">
        <button onClick={() => navigate('/submission-queue')}>
          <ListChecks size={15} />
          Manage Queue
        </button>
      </div>

      {/* Footer */}
      <div className="sidebar-footer">
        <div className="sidebar-footer-links">
          <div className="sidebar-footer-link">
            <HelpCircle size={15} />
            Support
          </div>
          <div className="sidebar-footer-link">
            <LogOut size={15} />
            Sign Out
          </div>
        </div>
        <div className="sidebar-divider" />
        <div className="sidebar-user">
          <div
            className="avatar-initials avatar-md"
            style={{ background: '#5B5FCF' }}
          >
            AU
          </div>
          <div className="sidebar-user-info">
            <div className="sidebar-user-name">Admin User</div>
            <div className="sidebar-user-role">Super Admin</div>
          </div>
        </div>
      </div>
    </aside>
  );
}
