import { Controller, Get, Query, Param } from '@nestjs/common';
import { ActivityService } from './activity.service';
import { ActivityEntity } from './entities/activity-log.entity';

@Controller('activity')
export class ActivityController {
  constructor(private readonly activityService: ActivityService) {}

  @Get()
  findByRestaurant(@Query('restaurantId') restaurantId: string, @Query('limit') limit?: number) {
    return this.activityService.findByRestaurant(restaurantId, limit);
  }

  @Get('entity/:entityType/:entityId')
  findByEntity(@Param('entityType') entityType: ActivityEntity, @Param('entityId') entityId: string) {
    return this.activityService.findByEntity(entityType, entityId);
  }

  @Get('user/:userId')
  findByUser(@Param('userId') userId: string, @Query('restaurantId') restaurantId: string) {
    return this.activityService.findByUser(userId, restaurantId);
  }
}
