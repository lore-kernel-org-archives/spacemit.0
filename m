Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469714;
	b=AN/Q2SlWhzC07fKeVbKU7Vi4uT+lMNlGVlvY4ShKpFB0gc3654MOHpsZrwrnN5rXkK20
	 HhjCf4a1bdIKYLQbPYzQ1yA8GO9tl1SeOi0Hj3KqUrUCMkdyhCtudiKENxaWaSYGjvnA5
	 f6dgM9UzznMim02Ar9VZrt0/z/tgl+DsNsebXIwzJCzS1YCWbzN4rTPf4NUa2u6k2Jjat
	 ehEjsXOXlUT5AJ8TI1Ufb8QsMzFutTxmF6uJwVr3paQ/mX88olD0X0+d6usXGUc5aRCeA
	 PcJrmPuGtjbeFOR6jCb0evnWVIojuOsCfWLauslNgH7yujYAp44b/EnywFb5nPx9alQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0oIgaHBRi/gxwNGeXVV+p1iG97xQWQi+YqJembfG7Lo=;
	b=TJasx/B4VmWhkrKNhEbjcjZDI4j9q+hEFjILz4Wi/Ci7+ZdMzyjCKNbo3piUGFpnpn/j
	 le7gjmcVK/XOx71krrgl+9w3ma8v+v8a/dErQOJbuaOoPQksw4vJ1aOZ3Crap+ugmhSwn
	 D6/6DX1bSQHm30vqJinVDeWEQZgGCbKGP0+n+heCHBa6m8MxtW/52clPnxKK0xL/xi5G9
	 XCgbear7qOKVoPSAISvnhr/HwUZybLHzK/DdavZJqtoHuuyCzlEaasnqrUHiX9xTq3/4o
	 EUCPHyi5SatnSs0b3Rbd7yEwfyZMFYgaQHvP+mhwQGXz7qDcO+95gytBzskMHW/4YuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDsPVQRx;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6DF606A692
	for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 14:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6DF606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDsPVQRx
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so914430a91.2
        for <spacemit@lists.linux.dev>; Mon, 28 Dec 2026 06:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469712; x=1799074512; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0oIgaHBRi/gxwNGeXVV+p1iG97xQWQi+YqJembfG7Lo=;
        b=rDsPVQRxZlLHk5iqQwubwQ1JWqu2/Dr9tHA7wk5QY0pj6rFHO8EEbaDpExNI33c7bZ
         AyCxutk1GlF/Ys+KxQ2K8tkjyB06UxEJlkR/C0UDvvssF7ZfOih0s1PSSdVu9x8PmnUv
         GRHtiHbpfW+dfp7nB/WiwLHCM8C9/BdvrC4GJZcVhJCqr1RomHoRC2D/PJKxvZiFdsT/
         o/Bcab5oiuHIlwDM3W3cnsYu8zx+0F7p/uw+sV1+1Jg6LsVWq5uivOf4oSgZGyiGWHcz
         4EeKWd+zdHXAG/shqSvkyDhY/cEf7ArVBqeGG4ravjbXroiWMAio1/WJx4jbTJCRVkW/
         X7Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469712; x=1799074512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0oIgaHBRi/gxwNGeXVV+p1iG97xQWQi+YqJembfG7Lo=;
        b=z6nBZW/kbY3rxJVblvetneV1ZiaztoXXy/J6LkceszisdNCsyo8Fq89p+34cYiVv25
         yO0XlM2C+Bf57BnU2par9+T9IvfpXDY3Sk1sf8sel/84zRlZMrc7EUrYRNpmj8EkYIRF
         Fue8Lpp+7ceInKzp5UY1adtkqwAzbq/qdZw52zteI7eXBUUnb/CDTahP1DBQLzrmpOGx
         byh5h2Vg9gR8aLE3WZwH5GZSt8hTnkULdNEAu2BPOyNPXGRZ2jX9jZ9r5ALOBUwcx6Um
         OwwUwhFcqtZWQEMxQVs772R3NK5uICcSmih7sYLmIxYiRYiq1+DZDNcGN9Y9NUlK4LmY
         JWRQ==
X-Forwarded-Encrypted: i=1; AL+hErFi4dC9zsIFjvAkLpJJZqHYY1SfGIhlxvRvp8QUlObx83y+cLaN0pjy9483oA6GA6UUfzewdd7q7g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHo6MPaFAfgFFHcdaSHe70ilr8l9BtOpFTO/3eNoIuaDgZ65/O6
	grSjSrkfsW3KeR517k+PexQDgZP94dAGFdevCUqc/TItq8UeSdGAmWLa
X-Gm-Gg: AZFdTZc4qSrBAhz3DN1ISpGLnOSPIeKbOzmd3O8EqGxjfIQkK1VwyAR/IiHI/TwoVY8
	dIey02yafGLZK+/uLIxmExSeU5667BKGpxFUFjJKBfUx7m+GXc3PnCRkcv/mukIqzGGaj+ZbU+Y
	f9bCulvvDq6hBTUp07pZf5nb7ovTlNr3HJouRCgdncuYugMU+mlrHNY48iqCYq9UrvsqK5iRwP8
	KL+uKmCauVYgBh9tcadZDjPwYL9XoxSGQZDPU52+qx6ZkAhIsN0tyL1jmo+AG56SDO/GyU35N87
	+GMhSqMSsQH7vVazghHu1HhaVtCSGSv/Gx2sgkKjMqM4wNytlxJ1VihM5fMtItcIH6rT+oxpUaA
	pm46CoWhu1t4Tax08TkUEVNbZXpF466EQ6mq5hMAWH5gEtKLCxkThQ973Q48jlcvQrXGkOoUr2Y
	FEOZHbBdlbZ2VqopckGPiFul/7267K6k8xs9FJ8njvL4KB08u4xonZ4y2ghRNZiHEZNedKJCzP4
	neeZA6S/NHb+1W9U8NheoMFQQdfnY7B7oroapl02QouBftJ/cglxZxj9TsA3/PNoh+iVfomeQnZ
	AfmJ7kcbIXhApkXB6ZPOvp97Ue7MQGYAWaJTjuuvX3xY4ORUu2AexqIsj7RLIlxe+L5EaIg=
X-Received: by 2002:a17:90b:1c8c:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3bbbb7d1855mr15099815a91.39.1798469712447;
        Mon, 28 Dec 2026 06:55:12 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:12 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature sensor support
Date: Mon, 28 Dec 2026 22:54:33 +0800
Message-ID: <20261228145434.47765-3-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Expose the seven on-die temperature sensors on the K3 SoC through the
thermal and hwmon interfaces. Mask threshold interrupts and poll the
sensors for temperature updates.

Read the voltage reference trim from NVMEM. Use the backup cell if the
primary value is below 8, or 0xd8 if both values are below 8. Enable
auto-zero and select temperature output before starting the sensors.

Serialize access to the shared channel selector and data register.
Wait at least 1 ms after selecting a channel to let the signal settle.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 MAINTAINERS                           |   1 +
 drivers/thermal/spacemit/Kconfig      |  11 ++
 drivers/thermal/spacemit/Makefile     |   1 +
 drivers/thermal/spacemit/k3_tsensor.c | 234 ++++++++++++++++++++++++++
 4 files changed, 247 insertions(+)
 create mode 100644 drivers/thermal/spacemit/k3_tsensor.c

diff --git a/MAINTAINERS b/MAINTAINERS
index b852a90873a0..d21b0bd475b0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26535,6 +26535,7 @@ SPACEMIT K3 THERMAL DRIVER
 M:	Jiayu Du <duge1256@gmail.com>
 S:	Maintained
 F:	Documentation/devicetree/bindings/thermal/spacemit,k3-tsensor.yaml
+F:	drivers/thermal/spacemit/k3_tsensor.c
 
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
diff --git a/drivers/thermal/spacemit/Kconfig b/drivers/thermal/spacemit/Kconfig
index de7b5ece5af2..00b19029916c 100644
--- a/drivers/thermal/spacemit/Kconfig
+++ b/drivers/thermal/spacemit/Kconfig
@@ -16,4 +16,15 @@ config SPACEMIT_K1_TSENSOR
 	  Say Y here if you want to enable thermal monitoring on SpacemiT K1.
 	  If compiled as a module, it will be called k1_tsensor.
 
+config SPACEMIT_K3_TSENSOR
+	tristate "SpacemiT K3 thermal sensor driver"
+	depends on THERMAL_OF && NVMEM
+	help
+	  Support the multiplexed on-die temperature sensors on SpacemiT K3.
+	  This driver reads calibration data through NVMEM and provides
+	  temperature readings using polling thermal zones. Hardware threshold
+	  interrupts are not supported.
+
+	  If compiled as a module, it will be called k3_tsensor.
+
 endmenu
diff --git a/drivers/thermal/spacemit/Makefile b/drivers/thermal/spacemit/Makefile
index 82b30741e4ec..8ea3b3a6a96a 100644
--- a/drivers/thermal/spacemit/Makefile
+++ b/drivers/thermal/spacemit/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
 obj-$(CONFIG_SPACEMIT_K1_TSENSOR)	+= k1_tsensor.o
+obj-$(CONFIG_SPACEMIT_K3_TSENSOR)	+= k3_tsensor.o
diff --git a/drivers/thermal/spacemit/k3_tsensor.c b/drivers/thermal/spacemit/k3_tsensor.c
new file mode 100644
index 000000000000..a22b953b3f2f
--- /dev/null
+++ b/drivers/thermal/spacemit/k3_tsensor.c
@@ -0,0 +1,234 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Thermal sensor driver for SpacemiT K3 SoC
+ *
+ * Copyright (C) 2026 Jiayu Du <duge1256@gmail.com>
+ */
+#include <linux/bitfield.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/nvmem-consumer.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+#include <linux/thermal.h>
+
+#include "../thermal_hwmon.h"
+
+#define K3_TSENSOR_CFG_REG		0x00
+#define K3_TSENSOR_CFG_ENABLE		BIT(0)
+#define K3_TSENSOR_CFG_DIV		GENMASK(3, 2)
+#define K3_TSENSOR_CFG_DIV_4		0
+#define K3_TSENSOR_CFG_VREF		GENMASK(14, 7)
+#define K3_TSENSOR_CFG_AUTOZERO		BIT(25)	/* Disabling auto-zero can cause a 3-5 C error. */
+#define K3_TSENSOR_CFG_OUT_SEL		BIT(26)	/* 0 = temperature, 1 = internal voltage (debug) */
+
+#define K3_TSENSOR_SELECT_REG		0x04
+#define K3_TSENSOR_INT_ENB_REG		0x08
+#define K3_TSENSOR_INT_CLR_REG		0x10
+#define K3_TSENSOR_INT_MASK_ALL		GENMASK(31, 0)
+
+#define K3_TSENSOR_DATA_REG		0x18
+#define K3_TSENSOR_DATA_MASK		GENMASK(11, 0)
+
+#define MAX_SENSOR_NUMBER		8
+#define K3_TSENSOR_UNUSED_CHANNEL	1
+#define K3_TSENSOR_SETTLE_MIN_US	1000
+#define K3_TSENSOR_SETTLE_MAX_US	2000
+#define TEMPERATURE_OFFSET_C		274
+#define TEMP_RAW_PER_C			8
+#define CALIB_VREF_MIN			8
+#define CALIB_VREF_DEFAULT		0xd8
+
+struct k3_tsensor_channel {
+	struct k3_tsensor *ts;
+	int id;
+};
+
+struct k3_tsensor {
+	void __iomem *base;
+	/* Protects channel selection and sample reads. */
+	struct mutex lock;
+	struct k3_tsensor_channel ch[MAX_SENSOR_NUMBER];
+};
+
+static int k3_tsensor_read_calibration(struct device *dev, u8 *trim)
+{
+	u32 val;
+	int ret;
+
+	ret = nvmem_cell_read_variable_le_u32(dev, "soc_rtemp_trim", &val);
+	if (ret)
+		return ret;
+
+	if (val < CALIB_VREF_MIN) {
+		ret = nvmem_cell_read_variable_le_u32(dev, "soc_rtemp_trim1", &val);
+		if (ret)
+			return ret;
+	}
+
+	if (val < CALIB_VREF_MIN) {
+		val = CALIB_VREF_DEFAULT;
+		dev_warn(dev, "Using default temperature calibration\n");
+	}
+
+	*trim = val;
+
+	return 0;
+}
+
+static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
+{
+	u32 val;
+
+	/* INT_ENB has no global enable bit. A set bit masks its interrupt. */
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_ENB_REG);
+	/* INT_CLR is write-one-to-clear. */
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
+
+	val = readl(ts->base + K3_TSENSOR_CFG_REG);
+	val &= ~(K3_TSENSOR_CFG_ENABLE | K3_TSENSOR_CFG_DIV |
+		 K3_TSENSOR_CFG_VREF | K3_TSENSOR_CFG_OUT_SEL);
+	val |= FIELD_PREP(K3_TSENSOR_CFG_DIV, K3_TSENSOR_CFG_DIV_4) |
+	       FIELD_PREP(K3_TSENSOR_CFG_VREF, trim) |
+	       K3_TSENSOR_CFG_AUTOZERO;
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+
+	val |= K3_TSENSOR_CFG_ENABLE;
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+}
+
+static int k3_tsensor_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	struct k3_tsensor_channel *ch = thermal_zone_device_priv(tz);
+	struct k3_tsensor *ts = ch->ts;
+	u32 val;
+
+	mutex_lock(&ts->lock);
+	writel(ch->id, ts->base + K3_TSENSOR_SELECT_REG);
+	/*
+	 * DATA updates at least every 100 us. SpacemiT recommends 1 ms
+	 * for the analog signal to settle after switching channels.
+	 */
+	usleep_range(K3_TSENSOR_SETTLE_MIN_US, K3_TSENSOR_SETTLE_MAX_US);
+	val = readl(ts->base + K3_TSENSOR_DATA_REG);
+	mutex_unlock(&ts->lock);
+
+	*temp = FIELD_GET(K3_TSENSOR_DATA_MASK, val);
+	*temp *= 1000;
+	*temp /= TEMP_RAW_PER_C;
+	*temp -= TEMPERATURE_OFFSET_C * 1000;
+
+	return 0;
+}
+
+static const struct thermal_zone_device_ops k3_tsensor_ops = {
+	.get_temp = k3_tsensor_get_temp,
+};
+
+static void k3_tsensor_shutdown(struct k3_tsensor *ts)
+{
+	u32 val;
+
+	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_ENB_REG);
+
+	val = readl(ts->base + K3_TSENSOR_CFG_REG);
+	val &= ~K3_TSENSOR_CFG_ENABLE;
+	writel(val, ts->base + K3_TSENSOR_CFG_REG);
+}
+
+static void k3_tsensor_shutdown_action(void *data)
+{
+	k3_tsensor_shutdown(data);
+}
+
+static int k3_tsensor_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct k3_tsensor *ts;
+	struct reset_control *reset;
+	struct thermal_zone_device *tzd;
+	struct clk *clk;
+	u8 trim;
+	int i, ret;
+
+	ts = devm_kzalloc(dev, sizeof(*ts), GFP_KERNEL);
+	if (!ts)
+		return -ENOMEM;
+
+	ts->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(ts->base))
+		return PTR_ERR(ts->base);
+
+	ret = k3_tsensor_read_calibration(dev, &trim);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read calibration\n");
+
+	ret = devm_mutex_init(dev, &ts->lock);
+	if (ret)
+		return ret;
+
+	reset = devm_reset_control_get_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "Failed to get/deassert reset control\n");
+
+	clk = devm_clk_get_enabled(dev, "core");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get core clock\n");
+
+	clk = devm_clk_get_enabled(dev, "bus");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "Failed to get bus clock\n");
+
+	k3_tsensor_init(ts, trim);
+
+	/* Unregister polling zones before stopping sampling */
+	ret = devm_add_action_or_reset(dev, k3_tsensor_shutdown_action, ts);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < MAX_SENSOR_NUMBER; ++i) {
+		if (i == K3_TSENSOR_UNUSED_CHANNEL)
+			continue;
+
+		ts->ch[i].id = i;
+		ts->ch[i].ts = ts;
+		tzd = devm_thermal_of_zone_register(dev, i, ts->ch + i, &k3_tsensor_ops);
+		if (IS_ERR(tzd)) {
+			ret = PTR_ERR(tzd);
+			if (ret == -ENODEV)
+				continue;
+
+			return ret;
+		}
+
+		devm_thermal_add_hwmon_sysfs(dev, tzd);
+	}
+
+	return 0;
+}
+
+static const struct of_device_id k3_tsensor_dt_ids[] = {
+	{ .compatible = "spacemit,k3-tsensor" },
+	{ }
+};
+
+MODULE_DEVICE_TABLE(of, k3_tsensor_dt_ids);
+
+static struct platform_driver k3_tsensor_driver = {
+	.driver = {
+		.name		= "k3_tsensor",
+		.of_match_table = k3_tsensor_dt_ids,
+	},
+	.probe	= k3_tsensor_probe,
+};
+module_platform_driver(k3_tsensor_driver);
+
+MODULE_DESCRIPTION("SpacemiT K3 Thermal Sensor Driver");
+MODULE_AUTHOR("Jiayu Du <duge1256@gmail.com>");
+MODULE_LICENSE("GPL");
-- 
2.43.0

