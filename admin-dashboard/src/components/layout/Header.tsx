import { useState } from 'react';
import { useNavigate, useLocation } from 'react-router-dom';
import { Search, Bell, History, HelpCircle } from 'lucide-react';

const tabs = [
  { label: 'Queue', path: '/submission-queue' },
  { label: 'Reports', path: '/reports' },
];

const searchPlaceholders: Record<string, string> = {
  '/': 'Search parameters...',
  '/historical-places': 'Search historical places...',
  '/submission-queue': 'Search submissions...',
  '/users': 'Search system logs or users...',
  '/settings': 'Search settings...',
};

export default function Header() {
  const navigate = useNavigate();
  const location = useLocation();
  const [query, setQuery] = useState('');

  const placeholder = searchPlaceholders[location.pathname] ?? 'Search...';

  return (
    <header className="header">
      {/* Search */}
      <div className="header-search">
        <Search size={14} className="header-search-icon" />
        <input
          type="text"
          placeholder={placeholder}
          value={query}
          onChange={e => setQuery(e.target.value)}
        />
      </div>

      {/* Tabs */}
      <div className="header-tabs">
        {tabs.map(tab => (
          <button
            key={tab.path}
            className={`header-tab ${location.pathname === tab.path ? 'active' : ''}`}
            onClick={() => navigate(tab.path)}
          >
            {tab.label}
          </button>
        ))}
      </div>

      <div className="header-spacer" />

      {/* Actions */}
      <div className="header-actions">
        <button className="header-icon-btn" title="Notifications">
          <Bell size={16} />
          <span className="header-badge" />
        </button>
        <button className="header-icon-btn" title="History">
          <History size={16} />
        </button>
        <button className="header-icon-btn" title="Help">
          <HelpCircle size={16} />
        </button>
      </div>

      {/* User */}
      <div className="header-user">
        <div className="header-user-info">
          <div className="header-user-name">Admin User</div>
          <div className="header-user-role">Super Admin</div>
        </div>
        <div
          className="avatar-initials avatar-md"
          style={{ background: '#5B5FCF' }}
        >
          AU
        </div>
      </div>
    </header>
  );
}
