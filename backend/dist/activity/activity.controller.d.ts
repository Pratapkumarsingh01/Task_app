import { ActivityService } from './activity.service';
import { ActivityEntity } from './entities/activity-log.entity';
export declare class ActivityController {
    private readonly activityService;
    constructor(activityService: ActivityService);
    findByRestaurant(restaurantId: string, limit?: number): Promise<import("./entities/activity-log.entity").ActivityLog[]>;
    findByEntity(entityType: ActivityEntity, entityId: string): Promise<import("./entities/activity-log.entity").ActivityLog[]>;
    findByUser(userId: string, restaurantId: string): Promise<import("./entities/activity-log.entity").ActivityLog[]>;
}
