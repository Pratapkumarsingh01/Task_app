import { Restaurant } from '../../restaurants/entities/restaurant.entity';
import { Task } from '../../tasks/entities/task.entity';
import { ActivityLog } from '../../activity/entities/activity-log.entity';
export declare enum UserRole {
    OWNER = "owner",
    MANAGER = "manager",
    STAFF = "staff"
}
export declare enum UserStatus {
    ACTIVE = "active",
    INACTIVE = "inactive",
    SUSPENDED = "suspended"
}
export declare class User {
    id: string;
    email: string;
    password: string;
    firstName: string;
    lastName: string;
    phoneNumber: string;
    role: UserRole;
    status: UserStatus;
    avatarUrl: string;
    isEmailVerified: boolean;
    lastLoginAt: Date;
    refreshToken: string;
    restaurantId: string;
    restaurant: Restaurant;
    assignedTasks: Task[];
    createdTasks: Task[];
    activities: ActivityLog[];
    emailLower: string;
    createdAt: Date;
    updatedAt: Date;
}
