import { Repository } from 'typeorm';
import { ActivityLog, ActivityAction, ActivityEntity } from './entities/activity-log.entity';
export declare class ActivityService {
    private activityRepository;
    constructor(activityRepository: Repository<ActivityLog>);
    create(createActivityDto: any): Promise<ActivityLog>;
    logAction(action: ActivityAction, entityType: ActivityEntity, entityId: string, userId: string, restaurantId: string, description?: string, oldValues?: Record<string, any>, newValues?: Record<string, any>, metadata?: any): Promise<ActivityLog>;
    findByRestaurant(restaurantId: string, limit?: number): Promise<ActivityLog[]>;
    findByEntity(entityType: ActivityEntity, entityId: string): Promise<ActivityLog[]>;
    findByUser(userId: string, restaurantId: string): Promise<ActivityLog[]>;
}
