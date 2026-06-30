import { useState } from 'react';
import { useForm } from 'react-hook-form';
import { Save } from 'lucide-react';
import { defaultSettings } from '../../data/mockActivity';
import type { AppSettings } from '../../types';
import toast from 'react-hot-toast';

const TABS = ['General', 'Notifications', 'Moderation', 'Features', 'System'];

interface ToggleRowProps { label: string; desc: string; checked: boolean; onChange: (v: boolean) => void }
function ToggleRow({ label, desc, checked, onChange }: ToggleRowProps) {
  return (
    <div className="settings-row">
      <div className="settings-row-info">
        <div className="settings-row-label">{label}</div>
        <div className="settings-row-desc">{desc}</div>
      </div>
      <label className="toggle">
        <input type="checkbox" checked={checked} onChange={e => onChange(e.target.checked)} />
        <span className="toggle-slider" />
      </label>
    </div>
  );
}

export default function SettingsPage() {
  const [tab, setTab] = useState('General');
  const [settings, setSettings] = useState<AppSettings>(defaultSettings);
  const { register, handleSubmit } = useForm({ defaultValues: settings.general });

  const onSaveGeneral = (data: any) => {
    setSettings(prev => ({ ...prev, general: data }));
    toast.success('Settings saved!');
  };

  const updateNotif = (key: keyof AppSettings['notifications'], val: boolean) => {
    setSettings(prev => ({ ...prev, notifications: { ...prev.notifications, [key]: val } }));
  };
  const updateMod = (key: keyof AppSettings['moderation'], val: boolean) => {
    setSettings(prev => ({ ...prev, moderation: { ...prev.moderation, [key]: val } }));
  };
  const updateFeature = (key: keyof AppSettings['features'], val: boolean) => {
    setSettings(prev => ({ ...prev, features: { ...prev.features, [key]: val } }));
  };

  return (
    <div>
      <div className="page-header">
        <div>
          <h1 className="page-title">App Settings</h1>
          <p className="page-subtitle">Manage application configuration, moderation rules, and feature toggles.</p>
        </div>
      </div>

      <div className="settings-tabs">
        {TABS.map(t => (
          <button key={t} className={`settings-tab ${tab === t ? 'active' : ''}`} onClick={() => setTab(t)}>{t}</button>
        ))}
      </div>

      {/* General */}
      {tab === 'General' && (
        <form onSubmit={handleSubmit(onSaveGeneral)}>
          <div className="card" style={{ maxWidth: 700 }}>
            <div className="card-header"><span className="card-title">General Settings</span></div>
            <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
              <div className="form-group">
                <label className="form-label">App Name</label>
                <input {...register('appName')} className="form-input" />
              </div>
              <div className="form-group">
                <label className="form-label">App Description</label>
                <textarea {...register('appDescription')} className="form-input form-textarea" />
              </div>
              <div className="form-grid-2">
                <div className="form-group">
                  <label className="form-label">Contact Email</label>
                  <input {...register('contactEmail')} className="form-input" type="email" />
                </div>
                <div className="form-group">
                  <label className="form-label">Contact Phone</label>
                  <input {...register('contactPhone')} className="form-input" />
                </div>
              </div>
              <div className="form-group">
                <label className="form-label">Website URL</label>
                <input {...register('websiteUrl')} className="form-input" />
              </div>
            </div>
            <div style={{ marginTop: 20, display: 'flex', justifyContent: 'flex-end' }}>
              <button type="submit" className="btn btn-primary">
                <Save size={14} /> Save Changes
              </button>
            </div>
          </div>
        </form>
      )}

      {/* Notifications */}
      {tab === 'Notifications' && (
        <div className="card" style={{ maxWidth: 700 }}>
          <div className="card-header"><span className="card-title">Notification Settings</span></div>
          <ToggleRow label="Email on New Submission" desc="Receive email when a new place is submitted." checked={settings.notifications.emailOnNewSubmission} onChange={v => updateNotif('emailOnNewSubmission', v)} />
          <ToggleRow label="Email on Approval" desc="Notify contributor when their submission is approved." checked={settings.notifications.emailOnApproval} onChange={v => updateNotif('emailOnApproval', v)} />
          <ToggleRow label="Email on Rejection" desc="Notify contributor when their submission is rejected." checked={settings.notifications.emailOnRejection} onChange={v => updateNotif('emailOnRejection', v)} />
          <ToggleRow label="Push Notifications" desc="Enable in-app push notifications for admin events." checked={settings.notifications.pushNotifications} onChange={v => updateNotif('pushNotifications', v)} />
          <ToggleRow label="Weekly Digest" desc="Send a weekly summary digest to all admins." checked={settings.notifications.weeklyDigest} onChange={v => updateNotif('weeklyDigest', v)} />
          <div style={{ marginTop: 20, display: 'flex', justifyContent: 'flex-end' }}>
            <button className="btn btn-primary" onClick={() => toast.success('Notification settings saved!')}><Save size={14} /> Save Changes</button>
          </div>
        </div>
      )}

      {/* Moderation */}
      {tab === 'Moderation' && (
        <div style={{ display: 'flex', flexDirection: 'column', gap: 16, maxWidth: 700 }}>
          <div className="card">
            <div className="card-header"><span className="card-title">Moderation Settings</span></div>
            <ToggleRow label="Auto-approve Verified Contributors" desc="Automatically approve submissions from users with Verified status." checked={settings.moderation.autoApproveVerifiedContributors} onChange={v => updateMod('autoApproveVerifiedContributors', v)} />
            <ToggleRow label="Require Images for Submission" desc="Submissions must include at least one image." checked={settings.moderation.requireImagesForSubmission} onChange={v => updateMod('requireImagesForSubmission', v)} />
            <ToggleRow label="AI Screening Enabled" desc="Use AI to flag low-quality or duplicate submissions automatically." checked={settings.moderation.aiScreeningEnabled} onChange={v => updateMod('aiScreeningEnabled', v)} />
            <div className="settings-row">
              <div className="settings-row-info">
                <div className="settings-row-label">Min. Description Length</div>
                <div className="settings-row-desc">Minimum characters required in submission description.</div>
              </div>
              <input
                type="number"
                className="form-input"
                style={{ width: 80 }}
                value={settings.moderation.minDescriptionLength}
                onChange={e => setSettings(prev => ({ ...prev, moderation: { ...prev.moderation, minDescriptionLength: Number(e.target.value) } }))}
              />
            </div>
            <div className="settings-row">
              <div className="settings-row-info">
                <div className="settings-row-label">Max Pending Per User</div>
                <div className="settings-row-desc">Maximum simultaneous pending submissions per user.</div>
              </div>
              <input
                type="number"
                className="form-input"
                style={{ width: 80 }}
                value={settings.moderation.maxPendingPerUser}
                onChange={e => setSettings(prev => ({ ...prev, moderation: { ...prev.moderation, maxPendingPerUser: Number(e.target.value) } }))}
              />
            </div>
          </div>
          <div style={{ display: 'flex', justifyContent: 'flex-end' }}>
            <button className="btn btn-primary" onClick={() => toast.success('Moderation settings saved!')}><Save size={14} /> Save Changes</button>
          </div>
        </div>
      )}

      {/* Features */}
      {tab === 'Features' && (
        <div style={{ maxWidth: 700 }}>
          <div className="card">
            <div className="card-header"><span className="card-title">Feature Toggles</span></div>
            <ToggleRow label="User Submissions" desc="Allow community members to submit new historical places." checked={settings.features.userSubmissions} onChange={v => updateFeature('userSubmissions', v)} />
            <ToggleRow label="Map View" desc="Show interactive map view on the discovery screen." checked={settings.features.mapView} onChange={v => updateFeature('mapView', v)} />
            <ToggleRow label="Offline Mode" desc="Enable offline caching for browsing without internet." checked={settings.features.offlineMode} onChange={v => updateFeature('offlineMode', v)} />
            <ToggleRow label="Social Sharing" desc="Allow users to share historical places on social platforms." checked={settings.features.socialSharing} onChange={v => updateFeature('socialSharing', v)} />
            <ToggleRow label="Contributor Badges" desc="Show achievement badges on contributor profiles." checked={settings.features.contributorBadges} onChange={v => updateFeature('contributorBadges', v)} />
            <ToggleRow label="Historical Comparison" desc="Enable 'Then vs Now' photo comparison feature." checked={settings.features.historicalComparison} onChange={v => updateFeature('historicalComparison', v)} />
          </div>
          <div style={{ display: 'flex', justifyContent: 'flex-end', marginTop: 12 }}>
            <button className="btn btn-primary" onClick={() => toast.success('Feature settings saved!')}><Save size={14} /> Save Changes</button>
          </div>
        </div>
      )}

      {/* System */}
      {tab === 'System' && (
        <div className="card" style={{ maxWidth: 700 }}>
          <div className="card-header"><span className="card-title">System Preferences</span></div>
          <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
            {[
              { label: 'Export All Data', desc: 'Download a full backup of the database as JSON.', action: 'Export', variant: 'btn-secondary' },
              { label: 'Clear Cache', desc: 'Flush application caches and temporary files.', action: 'Clear Cache', variant: 'btn-warning' },
              { label: 'Maintenance Mode', desc: 'Put the app in maintenance mode for all users.', action: 'Enable', variant: 'btn-danger' },
              { label: 'System Health Check', desc: 'Run a full diagnostic check on all services.', action: 'Run Check', variant: 'btn-primary' },
            ].map(item => (
              <div key={item.label} className="settings-row">
                <div className="settings-row-info">
                  <div className="settings-row-label">{item.label}</div>
                  <div className="settings-row-desc">{item.desc}</div>
                </div>
                <button
                  className={`btn ${item.variant} btn-sm`}
                  onClick={() => toast.success(`${item.action} action triggered`)}
                >
                  {item.action}
                </button>
              </div>
            ))}
          </div>
        </div>
      )}
    </div>
  );
}
