import { Restaurant } from '../../restaurants/entities/restaurant.entity';
import { User } from '../../users/entities/user.entity';
import { Task } from '../../tasks/entities/task.entity';
export declare enum ActivityAction {
    CREATE = "create",
    UPDATE = "update",
    DELETE = "delete",
    COMPLETE = "complete",
    ASSIGN = "assign",
    LOGIN = "login",
    LOGOUT = "logout",
    SYNC = "sync"
}
export declare enum ActivityEntity {
    TASK = "task",
    USER = "user",
    RESTAURANT = "restaurant"
}
export declare class ActivityLog {
    id: string;
    action: ActivityAction;
    entityType: ActivityEntity;
    entityId: string;
    description: string;
    oldValues: Record<string, any>;
    newValues: Record<string, any>;
    ipAddress: string;
    userAgent: string;
    restaurantId: string;
    restaurant: Restaurant;
    userId: string;
    user: User;
    taskId: string;
    task: Task;
    metadata: {
        source?: 'web' | 'mobile' | 'api' | 'sync';
        deviceId?: string;
        sessionId?: string;
        requestId?: string;
    };
    createdAt: Date;
}
