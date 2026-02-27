import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { ActivityLog, ActivityAction, ActivityEntity } from './entities/activity-log.entity';

@Injectable()
export class ActivityService {
  constructor(
    @InjectRepository(ActivityLog)
    private activityRepository: Repository<ActivityLog>,
  ) {}

  async create(createActivityDto: any): Promise<ActivityLog> {
    const activity = this.activityRepository.create(createActivityDto);
    return this.activityRepository.save(activity);
  }

  async logAction(
    action: ActivityAction,
    entityType: ActivityEntity,
    entityId: string,
    userId: string,
    restaurantId: string,
    description?: string,
    oldValues?: Record<string, any>,
    newValues?: Record<string, any>,
    metadata?: any,
  ): Promise<ActivityLog> {
    return this.create({
      action,
      entityType,
      entityId,
      userId,
      restaurantId,
      description,
      oldValues,
      newValues,
      metadata,
    });
  }

  async findByRestaurant(restaurantId: string, limit = 100): Promise<ActivityLog[]> {
    return this.activityRepository.find({
      where: { restaurantId },
      relations: ['user'],
      order: { createdAt: 'DESC' },
      take: limit,
    });
  }

  async findByEntity(entityType: ActivityEntity, entityId: string): Promise<ActivityLog[]> {
    return this.activityRepository.find({
      where: { entityType, entityId },
      relations: ['user'],
      order: { createdAt: 'DESC' },
    });
  }

  async findByUser(userId: string, restaurantId: string): Promise<ActivityLog[]> {
    return this.activityRepository.find({
      where: { userId, restaurantId },
      relations: ['user'],
      order: { createdAt: 'DESC' },
      take: 50,
    });
  }
}
