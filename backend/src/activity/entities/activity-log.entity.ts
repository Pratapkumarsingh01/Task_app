import { Entity, PrimaryGeneratedColumn, Column, CreateDateColumn, ManyToOne, JoinColumn } from 'typeorm';
import { Restaurant } from '../../restaurants/entities/restaurant.entity';
import { User } from '../../users/entities/user.entity';
import { Task } from '../../tasks/entities/task.entity';

export enum ActivityAction {
  CREATE = 'create',
  UPDATE = 'update',
  DELETE = 'delete',
  COMPLETE = 'complete',
  ASSIGN = 'assign',
  LOGIN = 'login',
  LOGOUT = 'logout',
  SYNC = 'sync',
}

export enum ActivityEntity {
  TASK = 'task',
  USER = 'user',
  RESTAURANT = 'restaurant',
}

@Entity('activity_logs')
export class ActivityLog {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({
    type: 'enum',
    enum: ActivityAction,
  })
  action: ActivityAction;

  @Column({
    type: 'enum',
    enum: ActivityEntity,
  })
  entityType: ActivityEntity;

  @Column({ name: 'entity_id' })
  entityId: string;

  @Column({ type: 'text', nullable: true })
  description: string;

  @Column({ type: 'jsonb', nullable: true })
  oldValues: Record<string, any>;

  @Column({ type: 'jsonb', nullable: true })
  newValues: Record<string, any>;

  @Column({ name: 'ip_address', nullable: true })
  ipAddress: string;

  @Column({ name: 'user_agent', nullable: true })
  userAgent: string;

  // Multi-tenant relationship
  @Column({ name: 'restaurant_id' })
  restaurantId: string;

  @ManyToOne(() => Restaurant, { onDelete: 'CASCADE' })
  @JoinColumn({ name: 'restaurant_id' })
  restaurant: Restaurant;

  // User relationship
  @Column({ name: 'user_id', nullable: true })
  userId: string;

  @ManyToOne(() => User, user => user.activities, { nullable: true })
  @JoinColumn({ name: 'user_id' })
  user: User;

  // Optional task relationship for task activities
  @Column({ name: 'task_id', nullable: true })
  taskId: string;

  @ManyToOne(() => Task, { nullable: true })
  @JoinColumn({ name: 'task_id' })
  task: Task;

  // Metadata for additional context
  @Column({ type: 'jsonb', nullable: true })
  metadata: {
    source?: 'web' | 'mobile' | 'api' | 'sync';
    deviceId?: string;
    sessionId?: string;
    requestId?: string;
  };

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date;
}
