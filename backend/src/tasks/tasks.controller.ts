import { Controller, Get, Post, Body, Patch, Param, Delete, Query } from '@nestjs/common';
import { TasksService } from './tasks.service';
import { CreateTaskDto } from './dto/create-task.dto';
import { UpdateTaskDto } from './dto/update-task.dto';
import { TaskStatus } from './entities/task.entity';

@Controller('tasks')
export class TasksController {
  constructor(private readonly tasksService: TasksService) {}

  @Post()
  create(@Body() createTaskDto: CreateTaskDto) {
    return this.tasksService.create(createTaskDto);
  }

  @Get()
  findAll(@Query('restaurantId') restaurantId: string) {
    return this.tasksService.findAll(restaurantId);
  }

  @Get('status/:status')
  findByStatus(@Param('status') status: TaskStatus, @Query('restaurantId') restaurantId: string) {
    return this.tasksService.findByStatus(restaurantId, status);
  }

  @Get('assignee/:assigneeId')
  findByAssignee(@Param('assigneeId') assigneeId: string, @Query('restaurantId') restaurantId: string) {
    return this.tasksService.findByAssignee(restaurantId, assigneeId);
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.tasksService.findOne(id);
  }

  @Patch(':id')
  update(@Param('id') id: string, @Body() updateTaskDto: UpdateTaskDto) {
    return this.tasksService.update(id, updateTaskDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.tasksService.remove(id);
  }
}
