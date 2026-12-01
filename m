Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DA1606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=En+/L5h6;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=T7SB85/h
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2DFC8602FD;
	Wed,  2 Dec 2026 11:54:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2DFC8602FD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208874;
	bh=X8UeyGraO19gDNT1qzYlLai4RYfhb2me/wSGDZ6SXV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=En+/L5h6qIuoAVabNHWIv61Sr4JKPfmrKilhwGGGTtnGK7yfJL+lEH+6O0WmMXCuf
	 ShVw+cqjUCG+mmHnEj9k41+vMg4G7y+3s70uh4/MS5BVG+Cq3JzHCFuY3d6iKvO3Tj
	 7OuPKW1r4ZJrhNrQukg5LNONPmY9U2suWKR1c0us=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 33638F89C22; Wed,  2 Dec 2026 11:39:16 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EDAABF89C25;
	Wed,  2 Dec 2026 11:39:15 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 926FCF8053D; Tue,  1 Dec 2026 07:03:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796105015;
	b=lK1RUnmD4p4kPAdkdZ2r7JGxPhoBKM0ehmPlM1j3/BkPz3LAH3HBTYs/qhnJxz+L0BvD
	 AhF9iEf13JFa6+FwMMCE2j5nGOiMW7m+tqalceO6OI5p6utTpby3Qhc1QOG4bdBa45vkK
	 h/iG2TqDQiWqBSpUEd828hsjNJReDQa00x6S5DrS+j7rJkEBa+qa+R2iKqvRMxSpirehS
	 fkGMobVJvoy7LRIYW58K5rVBLGgpC5RnE5JAXPtLjhldjT7ARQ48eZA/yMeLBfEGedoR7
	 mB5kHNJavyKNh7MYcPidVu4WTuzT0H062oQMiePE7WPwYWocMgqJEkOzrlc7mmn9l1w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796105015;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=X8UeyGraO19gDNT1qzYlLai4RYfhb2me/wSGDZ6SXV8=;
	b=Cxze0Qq3UxfF8+82wrz4Z1Ig8p5Yh4N5OobsUYz4oem1X7hZc0fhhJ66SiOx8LAvBVbm
	 Tvl4nuR1Ag7h6AdliN40ocloznYqdYI9doNoUGJIwiZsDWpC+QV9FQSSll6RFdUjx8CXL
	 LyigJw4FLI0EaLarO+LmNLp1cA/Ht4T7nFbNqlv8nK3WGOdejKSPpshG8sFnFPTY+Y6hw
	 3AXbfNG6h1LiF4yOXkP+xlBAD6OizbWfbNBWeZMrOJjk4TLDcS9avguXlRkjeCrMxN6aR
	 uo+7ohIPf082XegNbVIQh1KTVxXq31oHi63X1EDeWIHy64ymjopHhpgCv1po9AcNptw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b="T7SB85/h";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id BBC8CF800D2
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 07:03:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BBC8CF800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=T7SB85/h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Yu42yyn9/zYdc7UFv1orFSivSJRxkbEB+4
	pc1+Y/B2s=; b=T7SB85/hpKVDcX49UTm86StcqsEPpumkEDzFX1zOxVZ/nYnM51
	HgHyno6sHIL58gT624fbgAy3G98KahECOEfHMAjiGcPKRuvOoYWJEy/NmIEM+Qfv
	TPbsbRj1cfxeevZ99hkeohiDjp8Xk1ePtkO9CZa7UMa2oTD6V+x5xFPB8=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBn0yceYw5rl2gVAQ--.485S4;
	Tue, 01 Dec 2026 14:03:19 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wangweidong.a@awinic.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461 speaker
 amplifier driver
Date: Tue,  1 Dec 2026 14:03:10 +0800
Message-ID: <20261201060310.2982169-3-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgBn0yceYw5rl2gVAQ--.485S4
X-Coremail-Antispam: 1UD129KBjvAXoWfZry7Xr13Ar1DWF1fCFyUKFg_yoW8KF47Go
	W29r1Sqw18t3y8XrWUWw1xGF9F9ay5Cwn2yFWay3yDJa4qk3WrGa1fGr1rJasFvF43tw17
	J34fXrWfWF4fZFyxn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUOr7k0a2IF6w4kM7kC6x804xWl14x267AKxVWrJVCq3wAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_Jryl82xGYIkIc2x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY
	1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20x
	vEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280
	aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzV
	Aqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7Mx
	kF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4U
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z2
	80aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5qoGJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAOsR
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: XXHQBUVQN72DXJBQTEHOAMQHRMN76OYJ
X-Message-ID-Hash: XXHQBUVQN72DXJBQTEHOAMQHRMN76OYJ
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:36:04 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XXHQBUVQN72DXJBQTEHOAMQHRMN76OYJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The AW88461 is an I2S speaker amplifier of the AW88395 family, used as the
speaker PA on Lenovo TB322FC tablets.  It reports PID 0x2308 and is tuned
from an ACF firmware image, so the AW88395 device library is reused for
parsing and profile selection instead of duplicating it.

Unlike its siblings the part has no sample-level VCALB backup register,
and it must be brought up as PWDN -> PLL lock -> AMPPD -> TXEN with a
volume ramp in both directions.  That sequencing runs from a work item
because the PCM trigger callback itself runs in atomic context.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 sound/soc/codecs/Kconfig   |  14 +
 sound/soc/codecs/Makefile  |   2 +
 sound/soc/codecs/aw88461.c | 657 +++++++++++++++++++++++++++++++++++++
 3 files changed, 673 insertions(+)
 create mode 100644 sound/soc/codecs/aw88461.c

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index ba59dabeeccd..6ec05c0cd62f 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -60,6 +60,7 @@ config SND_SOC_ALL_CODECS
 	imply SND_SOC_AW88166
 	imply SND_SOC_AW88261
 	imply SND_SOC_AW88399
+	imply SND_SOC_AW88461
 	imply SND_SOC_BT_SCO
 	imply SND_SOC_BD28623
 	imply SND_SOC_CHV3_CODEC
@@ -667,6 +668,19 @@ config SND_SOC_AW8738
 	  SND_SOC_SIMPLE_AMPLIFIER, but additionally allows setting the
 	  operation mode using the Awinic-specific one-wire pulse control.
 
+config SND_SOC_AW88461
+	tristate "Awinic AW88461 I2S amplifier"
+	depends on I2C
+	select REGMAP_I2C
+	select GPIOLIB
+	select FW_LOADER
+	select SND_SOC_AW88395_LIB
+	help
+	  Enable playback through the Awinic AW88461 amplifier, using the
+	  speaker tuning image named in devicetree.
+	  To compile this driver as a module, choose M here: the module
+	  will be called snd-soc-aw88461.
+
 config SND_SOC_AW88395_LIB
 	select CRC8
 	tristate
diff --git a/sound/soc/codecs/Makefile b/sound/soc/codecs/Makefile
index 3826f9e4fce8..3f08d2053524 100644
--- a/sound/soc/codecs/Makefile
+++ b/sound/soc/codecs/Makefile
@@ -56,6 +56,7 @@ snd-soc-aw88166-y := aw88166.o
 snd-soc-aw88261-y := aw88261.o
 snd-soc-aw88399-y := aw88399.o
 snd-soc-aw88399-lib-y := aw88399-lib.o
+snd-soc-aw88461-y := aw88461.o
 snd-soc-bd28623-y := bd28623.o
 snd-soc-bt-sco-y := bt-sco.o
 snd-soc-chv3-codec-y := chv3-codec.o
@@ -504,6 +505,7 @@ obj-$(CONFIG_SND_SOC_AW88166)	+=snd-soc-aw88166.o
 obj-$(CONFIG_SND_SOC_AW88261)	+=snd-soc-aw88261.o
 obj-$(CONFIG_SND_SOC_AW88399)	+= snd-soc-aw88399.o
 obj-$(CONFIG_SND_SOC_AW88399_LIB) += snd-soc-aw88399-lib.o
+obj-$(CONFIG_SND_SOC_AW88461)	+= snd-soc-aw88461.o
 obj-$(CONFIG_SND_SOC_BD28623)	+= snd-soc-bd28623.o
 obj-$(CONFIG_SND_SOC_BT_SCO)	+= snd-soc-bt-sco.o
 obj-$(CONFIG_SND_SOC_CHV3_CODEC) += snd-soc-chv3-codec.o
diff --git a/sound/soc/codecs/aw88461.c b/sound/soc/codecs/aw88461.c
new file mode 100644
index 000000000000..13144a6b2d6f
--- /dev/null
+++ b/sound/soc/codecs/aw88461.c
@@ -0,0 +1,657 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Awinic AW88461 I2S amplifier (PID 0x2308).
+ * Register layout and power sequencing follow the AWINIC PID 2308 driver.
+ */
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/firmware.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/string.h>
+#include <linux/unaligned.h>
+#include <linux/workqueue.h>
+#include <sound/pcm_params.h>
+#include <sound/soc.h>
+
+#include "aw88395/aw88395_device.h"
+
+#define AW88461_ID		0x00
+#define AW88461_SYSST		0x01
+#define AW88461_SYSINTM		0x03
+#define AW88461_SYSCTRL		0x04
+#define AW88461_SYSCTRL2		0x05
+#define AW88461_I2SCTRL1		0x06
+#define AW88461_NGCTRL3		0x5e
+#define AW88461_CHIP_ID		0x2308
+#define AW88461_SOFT_RESET	0x55aa
+#define AW88461_PWDN		BIT(0)
+#define AW88461_AMPPD		BIT(1)
+#define AW88461_HMUTE		BIT(8)
+#define AW88461_TXEN		BIT(13)
+#define AW88461_I2SEN		BIT(3)
+#define AW88461_ULS_HMUTE	BIT(15)
+#define AW88461_VOLUME		GENMASK(9, 0)
+#define AW88461_NOISE_GATE	BIT(0)
+#define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
+#define AW88461_BOOST_READY	BIT(9)
+#define AW88461_SWITCHING	BIT(8)
+#define AW88461_FAULTS		(BIT(11) | BIT(3) | BIT(1))
+
+struct aw88461 {
+	struct aw_device aw_dev;
+	struct gpio_desc *reset;
+	/* Serialize DAPM power transitions and mixer/DAI register access. */
+	struct mutex lock;
+	struct work_struct start_work;
+	unsigned int volume;
+	unsigned int profile_volume;
+	unsigned int profile_txen;
+	unsigned int i2sctrl1;
+	bool enabled;
+	bool running;
+	bool powered;
+	/* Register sequence of the Music profile, replayed after a reset. */
+	u8 *seq;
+	size_t seq_len;
+};
+
+static const struct regmap_config aw88461_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 16,
+	.val_format_endian = REGMAP_ENDIAN_BIG,
+	.max_register = 0x7f,
+};
+
+static void aw88461_reset(void *data)
+{
+	struct aw88461 *amp = data;
+
+	gpiod_set_value_cansleep(amp->reset, 1);
+}
+
+static int aw88461_apply_seq(struct aw88461 *amp)
+{
+	struct regmap *map = amp->aw_dev.regmap;
+	unsigned int i, address, value;
+	int ret;
+
+	ret = regmap_write(map, AW88461_ID, AW88461_SOFT_RESET);
+	if (ret)
+		return ret;
+	usleep_range(1000, 1200);
+	for (i = 0; i < amp->seq_len; i += 4) {
+		address = get_unaligned_le16(amp->seq + i);
+		value = get_unaligned_le16(amp->seq + i + 2);
+		/* PID 2308 has no software VCALB register; ff is its sentinel. */
+		if (address == 0xff)
+			continue;
+		if (address == AW88461_SYSINTM)
+			value = 0xffff;
+		if (address == AW88461_SYSCTRL) {
+			amp->profile_txen = value & AW88461_TXEN;
+			value |= AW88461_PWDN | AW88461_AMPPD |
+				 AW88461_HMUTE | AW88461_ULS_HMUTE;
+			value &= ~AW88461_TXEN;
+		}
+		if (address == AW88461_SYSCTRL2) {
+			amp->profile_volume = value & AW88461_VOLUME;
+			value |= AW88461_VOLUME;
+		}
+		ret = regmap_write(map, address, value);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+/*
+ * Park the chip in a silent, powered-down state.  The driver deliberately does
+ * not latch an error (and does not touch the profile loaded into the chip), so
+ * that the DAPM power-up event of the next playback can retry.
+ *
+ * This is entered from any failed step of the stop/start sequences, so it has
+ * to finish the job aw88461_stop() could not: leaving TXEN asserted would make
+ * the next start() bring the chip out of power-down with the transmitter
+ * already enabled instead of following PWDN -> PLL lock -> AMPPD -> TXEN, and
+ * leaving the attenuated volume behind would make start() jump to full volume
+ * before its fade-in begins.
+ */
+static int aw88461_down(struct aw88461 *amp, int error)
+{
+	struct regmap *map = amp->aw_dev.regmap;
+
+	amp->powered = false;
+	if (regmap_update_bits(map, AW88461_SYSCTRL,
+			       AW88461_HMUTE | AW88461_ULS_HMUTE,
+			       AW88461_HMUTE | AW88461_ULS_HMUTE))
+		dev_err(amp->aw_dev.dev, "failed to mute the amplifier\n");
+	if (regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0))
+		dev_err(amp->aw_dev.dev, "failed to disable the transmitter\n");
+	/* Write the register directly: aw88461_set_volume() is defined below. */
+	if (regmap_update_bits(map, AW88461_SYSCTRL2, AW88461_VOLUME, 1023))
+		dev_err(amp->aw_dev.dev, "failed to reset the volume\n");
+	if (regmap_update_bits(map, AW88461_SYSCTRL,
+			       AW88461_AMPPD | AW88461_PWDN,
+			       AW88461_AMPPD | AW88461_PWDN))
+		dev_err(amp->aw_dev.dev, "failed to power down the amplifier\n");
+	return error;
+}
+
+/*
+ * The fault bits of SYSST are sticky in the chip, so a hardware fault needs a
+ * reset; the ACF register sequence and the I2S format computed in hw_params()
+ * are replayed afterwards because the reset also drops them.
+ */
+static int aw88461_recover(struct aw88461 *amp, unsigned int status)
+{
+	dev_err(amp->aw_dev.dev, "amplifier fault, status %#x\n", status);
+	aw88461_reset(amp);
+	usleep_range(1000, 1200);
+	gpiod_set_value_cansleep(amp->reset, 0);
+	usleep_range(2000, 2500);
+	amp->powered = false;
+	if (aw88461_apply_seq(amp))
+		return -EIO;
+	if (amp->i2sctrl1)
+		regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
+				   GENMASK(9, 0), amp->i2sctrl1);
+	return aw88461_down(amp, -EIO);
+}
+
+static int aw88461_set_volume(struct aw88461 *amp, unsigned int attenuation)
+{
+	return regmap_update_bits(amp->aw_dev.regmap, AW88461_SYSCTRL2,
+				  AW88461_VOLUME, min(attenuation, 1023U));
+}
+
+static int aw88461_fade(struct aw88461 *amp, int from, int to,
+			unsigned int delay_us)
+{
+	int step = from < to ? 64 : -64;
+	int ret;
+
+	while (from != to) {
+		ret = aw88461_set_volume(amp, from);
+		if (ret)
+			return ret;
+		usleep_range(delay_us, delay_us + 10);
+		from = step > 0 ? min(from + step, to) : max(from + step, to);
+	}
+	return aw88461_set_volume(amp, to);
+}
+
+static int aw88461_stop(struct aw88461 *amp)
+{
+	struct regmap *map = amp->aw_dev.regmap;
+	int ret;
+
+	if (!amp->powered)
+		return 0;
+	amp->powered = false;
+	ret = regmap_update_bits(map, AW88461_SYSCTRL,
+				 AW88461_ULS_HMUTE, AW88461_ULS_HMUTE);
+	if (ret)
+		return aw88461_down(amp, ret);
+	ret = aw88461_fade(amp, min(amp->profile_volume + 1023 - amp->volume, 1023U),
+			   1023, 500);
+	if (ret)
+		return aw88461_down(amp, ret);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
+	if (ret)
+		return aw88461_down(amp, ret);
+	usleep_range(10000, 10500);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
+	if (ret)
+		return aw88461_down(amp, ret);
+	usleep_range(1000, 1200);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL,
+				 AW88461_AMPPD | AW88461_PWDN,
+				 AW88461_AMPPD | AW88461_PWDN);
+	return ret ? aw88461_down(amp, ret) : 0;
+}
+
+static bool aw88461_active(struct aw88461 *amp)
+{
+	return READ_ONCE(amp->enabled) && READ_ONCE(amp->running);
+}
+
+static int aw88461_start(struct aw88461 *amp)
+{
+	struct regmap *map = amp->aw_dev.regmap;
+	unsigned int status = 0, noise_gate, ready;
+	int ret;
+
+	if (amp->powered || !aw88461_active(amp))
+		return 0;
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_PWDN, 0);
+	if (ret)
+		goto down;
+	amp->powered = true;
+	usleep_range(2000, 2200);
+	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
+				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
+				       (status & AW88461_FAULTS) ||
+				       !aw88461_active(amp),
+				       2000, 100000);
+	if (ret) {
+		dev_err(amp->aw_dev.dev, "PLL lock failed: %d, status %#x\n", ret, status);
+		goto down;
+	}
+	/*
+	 * aw88461_active() may have changed while the poll was running, so check
+	 * the expected status bits instead of trusting the escape condition.
+	 */
+	if (!aw88461_active(amp))
+		return aw88461_stop(amp);
+	if (status & AW88461_FAULTS)
+		return aw88461_recover(amp, status);
+	if ((status & AW88461_PLL_LOCK) != AW88461_PLL_LOCK)
+		return aw88461_stop(amp);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_AMPPD, 0);
+	if (ret)
+		goto down;
+	usleep_range(1000, 1200);
+	ret = regmap_read(map, AW88461_NGCTRL3, &noise_gate);
+	if (ret)
+		goto down;
+	ready = AW88461_PLL_LOCK | AW88461_BOOST_READY;
+	if (!(noise_gate & AW88461_NOISE_GATE))
+		ready |= AW88461_SWITCHING;
+	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
+				       (status & ready) == ready ||
+				       (status & AW88461_FAULTS) ||
+				       !aw88461_active(amp),
+				       2000, 20000);
+	if (ret) {
+		dev_err(amp->aw_dev.dev, "amplifier ready failed: %d, status %#x\n", ret, status);
+		goto down;
+	}
+	if (!aw88461_active(amp))
+		return aw88461_stop(amp);
+	if (status & AW88461_FAULTS)
+		return aw88461_recover(amp, status);
+	if ((status & ready) != ready)
+		return aw88461_stop(amp);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN,
+				 amp->profile_txen);
+	if (ret)
+		goto down;
+	ret = regmap_update_bits(map, AW88461_SYSCTRL,
+				 AW88461_HMUTE | AW88461_ULS_HMUTE, 0);
+	if (ret)
+		goto down;
+	ret = aw88461_fade(amp, 1023,
+			   min(amp->profile_volume + 1023 - amp->volume, 1023U), 100);
+	if (ret)
+		goto down;
+	return 0;
+down:
+	return aw88461_down(amp, ret);
+}
+
+/*
+ * Pick the Music profile.  V1 ACF images are renumbered sequentially by
+ * aw_dev_create_prof_name_list_v1(), so the id is useless there and the name
+ * the library built for each entry has to be used instead.
+ */
+static int aw88461_music_profile(struct aw_device *aw_dev, u32 hdr_version)
+{
+	struct aw_prof_info *info = &aw_dev->prof_info;
+	unsigned int i;
+
+	if (hdr_version == AW88395_CFG_HDR_VER_V1) {
+		for (i = 0; i < info->count; i++) {
+			if (info->prof_name_list[i] &&
+			    !strncasecmp(info->prof_name_list[i], "Music",
+					 PROFILE_STR_MAX))
+				return i;
+		}
+	} else {
+		for (i = 0; i < info->count; i++) {
+			if (info->prof_desc[i].id == AW88395_PROFILE_MUSIC)
+				return i;
+		}
+	}
+	/* Single-profile images carry no usable name. */
+	if (info->count == 1)
+		return 0;
+	return -ENOENT;
+}
+
+static int aw88461_load_profile(struct aw88461 *amp)
+{
+	struct aw_device *aw_dev = &amp->aw_dev;
+	const struct firmware *fw;
+	struct aw_container *cfg;
+	struct aw_cfg_hdr *hdr;
+	struct aw_sec_data_desc *regs = NULL;
+	const char *name;
+	unsigned int i, address, value;
+	int idx, ret;
+
+	ret = device_property_read_string(aw_dev->dev, "firmware-name", &name);
+	if (ret)
+		return ret;
+	ret = request_firmware(&fw, name, aw_dev->dev);
+	if (ret)
+		return ret;
+	if (fw->size < sizeof(struct aw_cfg_hdr)) {
+		ret = -EINVAL;
+		goto release;
+	}
+	if (fw->size > INT_MAX) {
+		ret = -EFBIG;
+		goto release;
+	}
+	cfg = devm_kzalloc(aw_dev->dev, struct_size(cfg, data, fw->size), GFP_KERNEL);
+	if (!cfg) {
+		ret = -ENOMEM;
+		goto release;
+	}
+	cfg->len = fw->size;
+	memcpy(cfg->data, fw->data, fw->size);
+	ret = aw88395_dev_load_acf_check(aw_dev, cfg);
+	if (ret)
+		goto release;
+	ret = aw88395_dev_cfg_load(aw_dev, cfg);
+	if (ret)
+		goto release;
+	hdr = (struct aw_cfg_hdr *)cfg->data;
+	idx = aw88461_music_profile(aw_dev, hdr->hdr_version);
+	if (idx < 0) {
+		ret = idx;
+		goto release;
+	}
+	regs = &aw_dev->prof_info.prof_desc[idx].sec_desc[AW88395_DATA_TYPE_REG];
+	if (!regs->len || regs->len % 4) {
+		ret = -EINVAL;
+		goto release;
+	}
+	/* Validate the entire section before writing any of its registers. */
+	for (i = 0; i < regs->len; i += 4) {
+		address = get_unaligned_le16(regs->data + i);
+		value = get_unaligned_le16(regs->data + i + 2);
+		if (address == 0xff && !value)
+			continue;
+		if (!((address >= 3 && address <= 0x1f) ||
+		      (address >= 0x30 && address <= 0x38) ||
+		      (address >= 0x3a && address <= 0x3f) ||
+		      (address >= 0x50 && address <= 0x6d))) {
+			ret = -EINVAL;
+			goto release;
+		}
+	}
+	amp->seq = devm_kmemdup(aw_dev->dev, regs->data, regs->len, GFP_KERNEL);
+	if (!amp->seq) {
+		ret = -ENOMEM;
+		goto release;
+	}
+	amp->seq_len = regs->len;
+	ret = aw88461_apply_seq(amp);
+release:
+	release_firmware(fw);
+	return ret;
+}
+
+static int aw88461_hw_params(struct snd_pcm_substream *substream,
+			     struct snd_pcm_hw_params *params, struct snd_soc_dai *dai)
+{
+	struct aw88461 *amp = snd_soc_component_get_drvdata(dai->component);
+	unsigned int frame, val, width;
+	int ret;
+
+	if (params_rate(params) != 48000 || params_channels(params) != 2)
+		return -EINVAL;
+	switch (params_width(params)) {
+	case 16:
+		width = 0;
+		break;
+	case 24:
+		width = 2;
+		break;
+	case 32:
+		width = 3;
+		break;
+	default:
+		return -EINVAL;
+	}
+	frame = params_physical_width(params) == 16 ? 0 : 2;
+	val = FIELD_PREP(GENMASK(7, 6), width) |
+	      FIELD_PREP(GENMASK(5, 4), frame) | AW88461_I2SEN;
+	guard(mutex)(&amp->lock);
+	ret = regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
+				 GENMASK(9, 0), val);
+	if (ret)
+		return aw88461_down(amp, ret);
+	amp->i2sctrl1 = val;
+	return 0;
+}
+
+static int aw88461_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
+{
+	if ((fmt & SND_SOC_DAIFMT_FORMAT_MASK) != SND_SOC_DAIFMT_I2S ||
+	    (fmt & SND_SOC_DAIFMT_INV_MASK) != SND_SOC_DAIFMT_NB_NF ||
+	    (fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK) != SND_SOC_DAIFMT_BC_FC)
+		return -EINVAL;
+	return 0;
+}
+
+static int aw88461_trigger(struct snd_pcm_substream *substream, int cmd,
+			   struct snd_soc_dai *dai)
+{
+	struct aw88461 *amp = snd_soc_component_get_drvdata(dai->component);
+
+	switch (cmd) {
+	case SNDRV_PCM_TRIGGER_START:
+	case SNDRV_PCM_TRIGGER_RESUME:
+	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
+		WRITE_ONCE(amp->running, true);
+		break;
+	case SNDRV_PCM_TRIGGER_STOP:
+	case SNDRV_PCM_TRIGGER_SUSPEND:
+	case SNDRV_PCM_TRIGGER_PAUSE_PUSH:
+		WRITE_ONCE(amp->running, false);
+		break;
+	default:
+		return -EINVAL;
+	}
+	/* Trigger may be atomic; all I2C and power sequencing runs in work. */
+	schedule_work(&amp->start_work);
+	return 0;
+}
+
+static const struct snd_soc_dai_ops aw88461_dai_ops = {
+	.hw_params = aw88461_hw_params,
+	.set_fmt = aw88461_set_fmt,
+	.trigger = aw88461_trigger,
+};
+
+static struct snd_soc_dai_driver aw88461_dai = {
+	.name = "aw88461-aif",
+	.playback = {
+		.stream_name = "Playback",
+		.channels_min = 2,
+		.channels_max = 2,
+		.rates = SNDRV_PCM_RATE_48000,
+		.formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+			   SNDRV_PCM_FMTBIT_S32_LE,
+	},
+	.ops = &aw88461_dai_ops,
+};
+
+static int aw88461_volume_get(struct snd_kcontrol *kcontrol,
+			      struct snd_ctl_elem_value *value)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct aw88461 *amp = snd_soc_component_get_drvdata(component);
+
+	guard(mutex)(&amp->lock);
+	value->value.integer.value[0] = amp->volume;
+	return 0;
+}
+
+static int aw88461_volume_put(struct snd_kcontrol *kcontrol,
+			      struct snd_ctl_elem_value *value)
+{
+	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
+	struct aw88461 *amp = snd_soc_component_get_drvdata(component);
+	long volume = value->value.integer.value[0];
+	int ret;
+
+	if (volume < 0 || volume > 1023)
+		return -EINVAL;
+	guard(mutex)(&amp->lock);
+	if (amp->volume == volume)
+		return 0;
+	if (amp->powered) {
+		ret = aw88461_set_volume(amp, amp->profile_volume + 1023 - volume);
+		if (ret)
+			return aw88461_down(amp, ret);
+	}
+	amp->volume = volume;
+	return 1;
+}
+
+static const struct snd_kcontrol_new aw88461_controls[] = {
+	SOC_SINGLE_EXT("Playback Volume", SND_SOC_NOPM, 0, 1023, 0,
+		       aw88461_volume_get, aw88461_volume_put),
+};
+
+static int aw88461_event(struct snd_soc_dapm_widget *w,
+			 struct snd_kcontrol *kcontrol, int event)
+{
+	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
+	struct aw88461 *amp = snd_soc_component_get_drvdata(component);
+
+	if (event == SND_SOC_DAPM_POST_PMU) {
+		/* The I2S source may not start its clocks until PCM trigger. */
+		WRITE_ONCE(amp->enabled, true);
+		schedule_work(&amp->start_work);
+		return 0;
+	}
+	WRITE_ONCE(amp->enabled, false);
+	cancel_work_sync(&amp->start_work);
+	guard(mutex)(&amp->lock);
+	return aw88461_stop(amp);
+}
+
+static void aw88461_start_work(struct work_struct *work)
+{
+	struct aw88461 *amp = container_of(work, struct aw88461, start_work);
+	int ret;
+
+	guard(mutex)(&amp->lock);
+	ret = aw88461_active(amp) ? aw88461_start(amp) : aw88461_stop(amp);
+	if (ret)
+		dev_err(amp->aw_dev.dev, "amplifier power transition failed: %d\n", ret);
+}
+
+static void aw88461_cancel_work(void *data)
+{
+	struct aw88461 *amp = data;
+
+	WRITE_ONCE(amp->enabled, false);
+	disable_work_sync(&amp->start_work);
+}
+
+static const struct snd_soc_dapm_widget aw88461_widgets[] = {
+	SND_SOC_DAPM_AIF_IN("AIFIN", "Playback", 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_PGA_E("Amplifier", SND_SOC_NOPM, 0, 0, NULL, 0,
+			   aw88461_event, SND_SOC_DAPM_POST_PMU | SND_SOC_DAPM_PRE_PMD),
+	SND_SOC_DAPM_OUTPUT("OUT"),
+};
+
+static const struct snd_soc_dapm_route aw88461_routes[] = {
+	{ "Amplifier", NULL, "AIFIN" },
+	{ "OUT", NULL, "Amplifier" },
+};
+
+static const struct snd_soc_component_driver aw88461_component = {
+	.controls = aw88461_controls,
+	.num_controls = ARRAY_SIZE(aw88461_controls),
+	.dapm_widgets = aw88461_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(aw88461_widgets),
+	.dapm_routes = aw88461_routes,
+	.num_dapm_routes = ARRAY_SIZE(aw88461_routes),
+};
+
+static int aw88461_probe(struct i2c_client *client)
+{
+	struct aw88461 *amp;
+	unsigned int id;
+	int ret;
+
+	amp = devm_kzalloc(&client->dev, sizeof(*amp), GFP_KERNEL);
+	if (!amp)
+		return -ENOMEM;
+	amp->aw_dev.dev = &client->dev;
+	amp->aw_dev.i2c = client;
+	amp->aw_dev.chip_id = AW88461_CHIP_ID;
+	amp->aw_dev.prof_info.prof_type = AW88395_DEV_NONE_TYPE_ID;
+	/* Play at the profile level until userspace sets a volume. */
+	amp->volume = 1023;
+	ret = device_property_read_u32(&client->dev, "awinic,audio-channel", &amp->aw_dev.channel);
+	if (ret && device_property_present(&client->dev, "awinic,audio-channel"))
+		return ret;
+	mutex_init(&amp->lock);
+	INIT_WORK(&amp->start_work, aw88461_start_work);
+	i2c_set_clientdata(client, amp);
+	amp->aw_dev.regmap = devm_regmap_init_i2c(client, &aw88461_regmap_config);
+	if (IS_ERR(amp->aw_dev.regmap))
+		return PTR_ERR(amp->aw_dev.regmap);
+	amp->reset = devm_gpiod_get(&client->dev, "reset", GPIOD_OUT_HIGH);
+	if (IS_ERR(amp->reset))
+		return dev_err_probe(&client->dev, PTR_ERR(amp->reset), "reset GPIO unavailable\n");
+	ret = devm_add_action_or_reset(&client->dev, aw88461_reset, amp);
+	if (ret)
+		return ret;
+	usleep_range(1000, 1200);
+	gpiod_set_value_cansleep(amp->reset, 0);
+	usleep_range(2000, 2500);
+	ret = regmap_read(amp->aw_dev.regmap, AW88461_ID, &id);
+	if (ret)
+		return ret;
+	if (id != AW88461_CHIP_ID)
+		return dev_err_probe(&client->dev, -ENODEV, "unexpected chip ID %#x\n", id);
+	ret = aw88461_load_profile(amp);
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "amplifier profile load failed\n");
+	ret = devm_add_action_or_reset(&client->dev, aw88461_cancel_work, amp);
+	if (ret)
+		return ret;
+	return devm_snd_soc_register_component(&client->dev, &aw88461_component,
+					       &aw88461_dai, 1);
+}
+
+static void aw88461_shutdown(struct i2c_client *client)
+{
+	struct aw88461 *amp = i2c_get_clientdata(client);
+
+	aw88461_cancel_work(amp);
+	guard(mutex)(&amp->lock);
+	aw88461_reset(amp);
+}
+
+static const struct of_device_id aw88461_of_match[] = {
+	{ .compatible = "awinic,aw88461" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, aw88461_of_match);
+
+static struct i2c_driver aw88461_driver = {
+	.driver = {
+		.name = "aw88461",
+		.of_match_table = aw88461_of_match,
+	},
+	.probe = aw88461_probe,
+	.shutdown = aw88461_shutdown,
+};
+module_i2c_driver(aw88461_driver);
+
+MODULE_DESCRIPTION("Awinic AW88461 I2S amplifier driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0

