import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Task, TaskStatus, TaskPriority } from './entities/task.entity';

@Injectable()
export class TasksService {
  constructor(
    @InjectRepository(Task)
    private tasksRepository: Repository<Task>,
  ) {}

  async create(createTaskDto: any): Promise<Task> {
    const task = this.tasksRepository.create({
      ...createTaskDto,
      titleLower: createTaskDto.title.toLowerCase(),
    });
    return this.tasksRepository.save(task);
  }

  async findAll(restaurantId: string): Promise<Task[]> {
    return this.tasksRepository.find({
      where: { restaurantId, isDeleted: false },
      relations: ['assignedTo', 'createdBy'],
      order: { createdAt: 'DESC' },
    });
  }

  async findOne(id: string): Promise<Task | null> {
    return this.tasksRepository.findOne({
      where: { id, isDeleted: false },
      relations: ['assignedTo', 'createdBy', 'restaurant'],
    });
  }

  async update(id: string, updateTaskDto: any): Promise<Task> {
    if (updateTaskDto.title) {
      updateTaskDto.titleLower = updateTaskDto.title.toLowerCase();
    }
    if (updateTaskDto.status === TaskStatus.COMPLETED) {
      updateTaskDto.completedAt = new Date();
    }
    await this.tasksRepository.update(id, updateTaskDto);
    return this.findOne(id);
  }

  async remove(id: string): Promise<void> {
    await this.tasksRepository.update(id, { isDeleted: true });
  }

  async findByStatus(restaurantId: string, status: TaskStatus): Promise<Task[]> {
    return this.tasksRepository.find({
      where: { restaurantId, status, isDeleted: false },
      relations: ['assignedTo'],
      order: { priority: 'DESC', createdAt: 'DESC' },
    });
  }

  async findByAssignee(restaurantId: string, assigneeId: string): Promise<Task[]> {
    return this.tasksRepository.find({
      where: { restaurantId, assignedToId: assigneeId, isDeleted: false },
      relations: ['createdBy'],
      order: { priority: 'DESC', createdAt: 'DESC' },
    });
  }
}
