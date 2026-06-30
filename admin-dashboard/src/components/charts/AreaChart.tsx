import {
  AreaChart as RechartsArea, Area, XAxis, YAxis, CartesianGrid,
  Tooltip, ResponsiveContainer,
} from 'recharts';

interface DataPoint { month: string; submissions: number; approved: number }
interface Props { data: DataPoint[] }

export default function AreaChartComponent({ data }: Props) {
  return (
    <ResponsiveContainer width="100%" height={200}>
      <RechartsArea data={data}>
        <defs>
          <linearGradient id="subGrad" x1="0" y1="0" x2="0" y2="1">
            <stop offset="5%" stopColor="#5B5FCF" stopOpacity={0.2} />
            <stop offset="95%" stopColor="#5B5FCF" stopOpacity={0} />
          </linearGradient>
          <linearGradient id="appGrad" x1="0" y1="0" x2="0" y2="1">
            <stop offset="5%" stopColor="#10B981" stopOpacity={0.2} />
            <stop offset="95%" stopColor="#10B981" stopOpacity={0} />
          </linearGradient>
        </defs>
        <CartesianGrid strokeDasharray="3 3" stroke="#F3F4F6" />
        <XAxis dataKey="month" tick={{ fontSize: 11, fill: '#9CA3AF' }} axisLine={false} tickLine={false} />
        <YAxis tick={{ fontSize: 11, fill: '#9CA3AF' }} axisLine={false} tickLine={false} width={30} />
        <Tooltip
          contentStyle={{ borderRadius: 8, border: '1px solid #E5E7EB', fontSize: 12, boxShadow: '0 2px 8px rgba(0,0,0,0.08)' }}
          cursor={{ stroke: '#E5E7EB' }}
        />
        <Area type="monotone" dataKey="submissions" stroke="#5B5FCF" strokeWidth={2} fill="url(#subGrad)" name="Submissions" />
        <Area type="monotone" dataKey="approved" stroke="#10B981" strokeWidth={2} fill="url(#appGrad)" name="Approved" />
      </RechartsArea>
    </ResponsiveContainer>
  );
}
