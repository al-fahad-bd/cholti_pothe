export default function LoadingSpinner({ fullPage }: { fullPage?: boolean }) {
  if (fullPage) {
    return (
      <div className="loading-overlay">
        <div className="spinner" />
      </div>
    );
  }
  return <div className="spinner" />;
}
