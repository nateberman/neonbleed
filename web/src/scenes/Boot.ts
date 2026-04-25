import Phaser from 'phaser';

export class BootScene extends Phaser.Scene {
  private title!: Phaser.GameObjects.Text;
  private subtitle!: Phaser.GameObjects.Text;
  private signature!: Phaser.GameObjects.Text;

  constructor() {
    super('Boot');
  }

  create(): void {
    const { width, height } = this.scale;

    this.title = this.add
      .text(width / 2, height / 2 - 40, 'NEON BLEED', {
        fontFamily: 'VT323, monospace',
        fontSize: '128px',
        color: '#ff00aa',
      })
      .setOrigin(0.5)
      .setShadow(0, 0, '#ff00aa', 32, true, true);

    this.subtitle = this.add
      .text(width / 2, height / 2 + 60, '// neon bruise // game online soon //', {
        fontFamily: 'VT323, monospace',
        fontSize: '24px',
        color: '#00ffff',
      })
      .setOrigin(0.5)
      .setShadow(0, 0, '#00ffff', 12, true, true);

    this.signature = this.add
      .text(width - 24, height - 24, 'v0.0.0', {
        fontFamily: 'VT323, monospace',
        fontSize: '18px',
        color: '#ffffff',
      })
      .setOrigin(1, 1)
      .setAlpha(0.4);

    this.tweens.add({
      targets: this.title,
      alpha: { from: 1, to: 0.65 },
      duration: 1800,
      yoyo: true,
      repeat: -1,
      ease: 'Sine.easeInOut',
    });

    this.scale.on('resize', this.layout, this);
  }

  private layout(size: Phaser.Structs.Size): void {
    this.title.setPosition(size.width / 2, size.height / 2 - 40);
    this.subtitle.setPosition(size.width / 2, size.height / 2 + 60);
    this.signature.setPosition(size.width - 24, size.height - 24);
  }
}
