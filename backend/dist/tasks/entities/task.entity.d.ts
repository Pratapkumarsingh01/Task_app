import { Restaurant } from '../../restaurants/entities/restaurant.entity';
import { User } from '../../users/entities/user.entity';
export declare enum TaskStatus {
    PENDING = "pending",
    IN_PROGRESS = "in_progress",
    COMPLETED = "completed",
    CANCELLED = "cancelled"
}
export declare enum TaskPriority {
    LOW = "low",
    MEDIUM = "medium",
    HIGH = "high",
    URGENT = "urgent"
}
export declare enum TaskCategory {
    KITCHEN = "kitchen",
    SERVICE = "service",
    CLEANING = "cleaning",
    INVENTORY = "inventory",
    MAINTENANCE = "maintenance",
    ADMIN = "admin",
    OTHER = "other"
}
export declare class Task {
    id: string;
    title: string;
    description: string;
    status: TaskStatus;
    priority: TaskPriority;
    category: TaskCategory;
    restaurantId: string;
    restaurant: Restaurant;
    assignedToId: string;
    assignedTo: User;
    createdById: string;
    createdBy: User;
    dueDate: Date;
    completedAt: Date;
    syncVersion: number;
    lastSyncedAt: Date;
    isDeleted: boolean;
    metadata: {
        estimatedDuration?: number;
        actualDuration?: number;
        tags?: string[];
        attachments?: string[];
        location?: string;
    };
    titleLower: string;
    createdAt: Date;
    updatedAt: Date;
}
