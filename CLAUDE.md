# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

SSPanel-Metron is a PHP-based proxy service panel with multiple themes and features for managing VPN/proxy services. It's built using the Slim Framework v3 with Eloquent ORM, Smarty templating, and various payment gateways.

## Technology Stack

- **Framework**: Slim Framework v3.x
- **Database**: Eloquent ORM (Illuminate Database v5.2)
- **Templating**: Smarty v3
- **PHP Version**: 7.4+ (recommended)
- **Database**: MySQL 5.7+
- **Web Server**: Nginx 1.2+

## Key Development Commands

### Initial Setup Commands
```bash
# Install Composer dependencies
wget https://getcomposer.org/installer -O composer.phar && php composer.phar && php composer.phar install

# Copy configuration files
cp config/.config.example.php config/.config.php
cp config/.metron_setting.example.php config/.metron_setting.php
cp config/appprofile.example.php config/appprofile.php

# Download IP parsing library
php xcat Tool initQQWry

# Set file permissions
chmod -R 755 ./
chown -R www:www ./
```

### Core System Commands (via xcat CLI)
```bash
# Daily maintenance jobs
php xcat Job DailyJob

# User-related tasks
php xcat Job CheckJob          # Every minute
php xcat Job UserJob           # Hourly
php xcat Job CheckUserClassExpire  # Every minute
php xcat Job CheckUserExpire   # Hourly

# Email and notifications
php xcat Job SendMail          # Every minute
php xcat SendDiaryMail         # Daily traffic reports

# Security and monitoring
php xcat DetectBan            # Audit bans
php xcat DetectGFW            # Detect GFW blocks
php xcat DetectTransfer       # Check relay servers

# Backups
php xcat Backup full          # Full backup
php xcat Backup simple        # Core data backup

# Financial reports
php xcat FinanceMail day      # Daily
php xcat FinanceMail week     # Weekly
php xcat FinanceMail month    # Monthly
```

## Project Structure

### Core Directories
- `src/`: Main application source code
  - `Controllers/`: HTTP request handlers (Slim controllers)
  - `Models/`: Eloquent ORM models for database entities
  - `Services/`: Business logic services (Auth, Mail, Payment, etc.)
  - `Middleware/`: HTTP middleware (Auth, Admin, Guest)
  - `Utils/`: Utility classes (Telegram, QR codes, tools)
  - `Command/`: CLI command handlers
  - `Metron/`: Metron theme-specific functionality

- `app/`: Application bootstrap and configuration
  - `container.php`: DI container setup
  - `routes.php`: Route definitions
  - `middleware.php`: Middleware registration

- `config/`: Configuration files
  - `.config.php`: Main application config
  - `.metron_setting.php`: Metron theme settings
  - `appprofile.php`: Client configuration profiles

- `resources/`: Templates and static resources
  - `views/`: Smarty templates (material, metron themes)
  - `email/`: Email templates
  - `clients/`: Client software downloads
  - `conf/`: Configuration templates for various clients

- `public/`: Web-accessible files
  - `theme/`: Theme assets (CSS, JS, images)
  - `assets/`: Common static assets

### Key Models
- `User`: User accounts and authentication
- `Node`: Proxy/VPN server nodes
- `Shop`: Service packages and products
- `Paylist`: Payment transactions
- `Ticket`: Support tickets
- `Relay`: Relay/transit servers
- `TrafficLog`: Traffic usage logging

### Architecture Patterns

**MVC with Slim Framework**:
- Controllers handle HTTP requests/responses
- Models represent database entities with Eloquent ORM
- Views use Smarty templating system

**Service Layer**:
- Business logic separated into service classes
- Payment processing abstracted via Gateway pattern
- Authentication handled by Auth service

**Command Pattern**:
- CLI operations via `xcat` command runner
- Background jobs and maintenance tasks

**Multi-theme Support**:
- Template system supports multiple UI themes
- Theme-specific controllers and assets
- MetronSetting service manages theme configuration

## Configuration Management

The system uses multiple configuration files:
- Main settings in `config/.config.php`
- Theme settings in `config/.metron_setting.php`
- Client profiles in `config/appprofile.php`

Always copy from `.example.php` files and customize.

## Database Considerations

- Uses Eloquent ORM for database operations
- Main user table: `user`
- Node configuration: `ss_node`
- Payment tracking: `paylist`
- Migration files in `sql/` directory

## Security Notes

- Uses JWT tokens for API authentication
- Implements middleware for role-based access
- Supports Telegram bot integration for notifications
- Payment gateway integrations with multiple providers

## Theme System

The application supports multiple themes:
- **Material**: Material Design theme
- **Metron**: Modern responsive theme
- **Malio**: Alternative modern theme

Theme assets are in `public/theme/` and templates in `resources/views/`.