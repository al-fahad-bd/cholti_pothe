interface Props {
  name: string;
  avatarUrl?: string;
  color?: string;
  initials?: string;
  size?: 'sm' | 'md' | 'lg';
}

export default function Avatar({ name, avatarUrl, color = '#5B5FCF', initials, size = 'md' }: Props) {
  const cls = `avatar-${size}`;
  if (avatarUrl) {
    return <img src={avatarUrl} alt={name} className={`avatar ${cls}`} />;
  }
  const display = initials ?? name.split(' ').map(w => w[0]).join('').slice(0, 2).toUpperCase();
  return (
    <div className={`avatar-initials ${cls}`} style={{ background: color }} title={name}>
      {display}
    </div>
  );
}
