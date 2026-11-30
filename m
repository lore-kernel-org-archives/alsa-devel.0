Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC5E606A338
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=c/wsubwg;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mRw9YHg4
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2FCDF60416;
	Wed,  2 Dec 2026 11:42:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2FCDF60416
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208184;
	bh=xjwM4PgV+Lk7QL4woHG+gcPAxvdez8IR9qDXyDi7xeA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=c/wsubwgDd8+k8MXxj2enhQoBKbgXlWB2dEgoQyZ38wj1hX6HKlICoe0zJO7tRGbU
	 V1Ekxo9gkvPcswsR0OLZ8lpPO0V/fiuKMVh1UHPCsQgEidJ/X/T970BxVZrkzPC+km
	 40KfzAFxZLqpVrOg3B06CtOxZPRH5wsb3lR+5JFU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2AC04F80681; Wed,  2 Dec 2026 11:35:21 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2CC10F89884;
	Wed,  2 Dec 2026 11:35:20 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2A5A0F80542; Mon, 30 Nov 2026 16:29:06 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796052542;
	b=R91U2fyDBJV6v5CMaxPYReLsDvOhWQN6rd3aAUY5IYRaL48b9qtoovcwCAODgUTuo83v
	 qbSoFy4/qD1ghxnP4zYwtC3IfaITyleKwalgwfoBhZPU9GzCpoZVQKYKPlnbSVZIxHTK6
	 a40Fks3oScd+CqfujI+Ic/LK7Nub192n+Ss3MinrW7Odtbc4H5rAV2npJQkm+dJoDoXdb
	 r4Jtcuc/tjLQycZL4iiYPl+DuHQzPZ4bg4P4WYd6rwU1FRmU6Tcvp5fOSQAqYQ24tATM5
	 cWLWPOUDxc9LT1A4nB1tdPB5esN4sbJ19Hu+vrVtypPNLyr+C22/rKr6Rx1t5VSPzsQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796052542;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xjwM4PgV+Lk7QL4woHG+gcPAxvdez8IR9qDXyDi7xeA=;
	b=UzfFI/XG03QG0MXgAsg+8Nrvz0+PLOmI5WIl8DVbNuKCSbS3AZyTML7PgoXW2WjMSmsH
	 SPkkq/QZSrd0FCvTA9TJq62fDhY2X8dKKlhSsAuxNn4a+pUTnVNtIBSiF0zizWxW3DCNw
	 PBoA5ap0rNOZTOFFGxt2O5IVb1Ls25Dlm7OUFUSpk10KzfXbjD3JSgvVwKcSb4BWYMypd
	 /NTmV+phAkfJfsqYvlVsh5JsX1WbClmSfgTbjvHQ6MFzLFjv1llmTZ0vDOfg591FtI68H
	 CtD7C/HkqriAxsCRif257prLvRvGtOFtYV56XKPsoR+g3idapIeoz4DfkxC4sOyJCZA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=mRw9YHg4;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 8C5C9F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 16:28:58 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8C5C9F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=mRw9YHg4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=VunNiHtSkLVL8AKFcMr8i2eEh5w765UMOM
	ZHy5qAKx8=; b=mRw9YHg4NLvLxkQ60my16PWkplfmjDaTQ1srCyhnBu0FxxJLet
	ZMQcxv6pymvf5G4pMzPRKMwuzUrFdeyzNnOaX5LSN++fKKHtLIAvINJZ2D+YHdWw
	2WjOjeG/0oQokmMULbMQwG8RZ/R+wm4Dnagf/sHVgPa+NMFRWfM++37ys=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHSD0mlg1rbRQSAQ--.1304S4;
	Mon, 30 Nov 2026 23:28:48 +0800 (CST)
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
Subject: [PATCH 2/2] ASoC: codecs: aw88461: add the Awinic AW88461 speaker
 amplifier driver
Date: Mon, 30 Nov 2026 23:28:38 +0800
Message-ID: <20261130152838.979263-3-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130152838.979263-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261130152838.979263-1-xiaqinghuan@mail.ustc.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: 3pYKCgDHSD0mlg1rbRQSAQ--.1304S4
X-Coremail-Antispam: 1UD129KBjvAXoW3Cw4fKw4UCry7AF15Ary3twb_yoW8Zr1ruo
	W2qr1Sqw18t3y8XrW8Wwn7GF9F9ay5Cw1xtrWay3yDJ3WDC3W5Wa1fKr1rJ3sIvF43tw17
	JryfXr4fWFWfZFyxn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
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
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEIpAAxsp
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: CLG5CYFZ2SPBTH6ZOIMMOPHVOV5D3EZN
X-Message-ID-Hash: CLG5CYFZ2SPBTH6ZOIMMOPHVOV5D3EZN
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:32 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CLG5CYFZ2SPBTH6ZOIMMOPHVOV5D3EZN/>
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
 sound/soc/codecs/Kconfig   |  13 +
 sound/soc/codecs/Makefile  |   2 +
 sound/soc/codecs/aw88461.c | 547 +++++++++++++++++++++++++++++++++++++
 3 files changed, 562 insertions(+)
 create mode 100644 sound/soc/codecs/aw88461.c

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index ba59dab..e4642e2 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -667,6 +667,19 @@ config SND_SOC_AW8738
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
index 3826f9e..3f08d20 100644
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
index 0000000..73f37c2
--- /dev/null
+++ b/sound/soc/codecs/aw88461.c
@@ -0,0 +1,547 @@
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
+#define AW88461_ULS_HMUTE	BIT(15)
+#define AW88461_VOLUME		GENMASK(9, 0)
+#define AW88461_NOISE_GATE	BIT(0)
+#define AW88461_PLL_LOCK		(BIT(4) | BIT(0))
+#define AW88461_BOOST_READY	BIT(9)
+#define AW88461_SWITCHING	BIT(8)
+#define AW88461_FAULTS		(BIT(14) | BIT(11) | BIT(5) | BIT(3) | BIT(1))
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
+	bool enabled;
+	bool running;
+	bool powered;
+	bool faulted;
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
+static int aw88461_fault(struct aw88461 *amp, int error)
+{
+	amp->powered = false;
+	amp->faulted = true;
+	aw88461_reset(amp);
+	return error;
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
+		return aw88461_fault(amp, ret);
+	ret = aw88461_fade(amp, min(amp->profile_volume + 1023 - amp->volume, 1023U),
+			   1023, 500);
+	if (ret)
+		return aw88461_fault(amp, ret);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_HMUTE, AW88461_HMUTE);
+	if (ret)
+		return aw88461_fault(amp, ret);
+	usleep_range(10000, 10500);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN, 0);
+	if (ret)
+		return aw88461_fault(amp, ret);
+	usleep_range(1000, 1200);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL,
+				 AW88461_AMPPD | AW88461_PWDN,
+				 AW88461_AMPPD | AW88461_PWDN);
+	return ret ? aw88461_fault(amp, ret) : 0;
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
+	if (amp->faulted)
+		return -EIO;
+	if (amp->powered || !aw88461_active(amp))
+		return 0;
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_PWDN, 0);
+	if (ret)
+		goto stop;
+	amp->powered = true;
+	usleep_range(2000, 2200);
+	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
+				       (status & AW88461_PLL_LOCK) == AW88461_PLL_LOCK ||
+				       !aw88461_active(amp),
+				       2000, 100000);
+	if (ret) {
+		dev_err(amp->aw_dev.dev, "PLL lock failed: %d, status %#x\n", ret, status);
+		goto stop;
+	}
+	if (!aw88461_active(amp))
+		return aw88461_stop(amp);
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_AMPPD, 0);
+	if (ret)
+		goto stop;
+	usleep_range(1000, 1200);
+	ret = regmap_read(map, AW88461_NGCTRL3, &noise_gate);
+	if (ret)
+		goto stop;
+	ready = AW88461_PLL_LOCK | AW88461_BOOST_READY;
+	if (!(noise_gate & AW88461_NOISE_GATE))
+		ready |= AW88461_SWITCHING;
+	ret = regmap_read_poll_timeout(map, AW88461_SYSST, status,
+				       (status & ready) == ready || !aw88461_active(amp),
+				       2000, 20000);
+	if (ret) {
+		dev_err(amp->aw_dev.dev, "amplifier ready failed: %d, status %#x\n", ret, status);
+		goto stop;
+	}
+	if (!aw88461_active(amp))
+		return aw88461_stop(amp);
+	if (status & AW88461_FAULTS) {
+		ret = -EIO;
+		goto stop;
+	}
+	ret = regmap_update_bits(map, AW88461_SYSCTRL, AW88461_TXEN,
+				 amp->profile_txen);
+	if (ret)
+		goto stop;
+	ret = regmap_update_bits(map, AW88461_SYSCTRL,
+				 AW88461_HMUTE | AW88461_ULS_HMUTE, 0);
+	if (ret)
+		goto stop;
+	ret = aw88461_fade(amp, 1023,
+			   min(amp->profile_volume + 1023 - amp->volume, 1023U), 100);
+	if (ret)
+		goto stop;
+	return 0;
+stop:
+	return aw88461_fault(amp, ret);
+}
+
+static int aw88461_load_profile(struct aw88461 *amp)
+{
+	struct aw_device *aw_dev = &amp->aw_dev;
+	const struct firmware *fw;
+	struct aw_container *cfg;
+	struct aw_sec_data_desc *regs = NULL;
+	const char *name;
+	unsigned int i, address, value;
+	int ret;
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
+	for (i = 0; i < aw_dev->prof_info.count; i++) {
+		struct aw_prof_desc *profile = &aw_dev->prof_info.prof_desc[i];
+
+		if (profile->id == AW88395_PROFILE_MUSIC) {
+			regs = &profile->sec_desc[AW88395_DATA_TYPE_REG];
+			break;
+		}
+	}
+	ret = -EINVAL;
+	if (!regs || !regs->len || regs->len % 4)
+		goto release;
+	/* Validate the entire section before writing any of its registers. */
+	for (i = 0; i < regs->len; i += 4) {
+		address = get_unaligned_le16(regs->data + i);
+		value = get_unaligned_le16(regs->data + i + 2);
+		if (address == 0xff && !value)
+			continue;
+		if (!((address >= 3 && address <= 0x1f) ||
+		      (address >= 0x30 && address <= 0x38) ||
+		      (address >= 0x3a && address <= 0x3f) ||
+		      (address >= 0x50 && address <= 0x6d)))
+			goto release;
+	}
+	ret = regmap_write(aw_dev->regmap, AW88461_ID, AW88461_SOFT_RESET);
+	if (ret)
+		goto release;
+	usleep_range(1000, 1200);
+	for (i = 0; i < regs->len; i += 4) {
+		address = get_unaligned_le16(regs->data + i);
+		value = get_unaligned_le16(regs->data + i + 2);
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
+		ret = regmap_write(aw_dev->regmap, address, value);
+		if (ret)
+			goto release;
+	}
+release:
+	release_firmware(fw);
+	return ret;
+}
+
+static int aw88461_hw_params(struct snd_pcm_substream *substream,
+			     struct snd_pcm_hw_params *params, struct snd_soc_dai *dai)
+{
+	struct aw88461 *amp = snd_soc_component_get_drvdata(dai->component);
+	unsigned int frame, width;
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
+	guard(mutex)(&amp->lock);
+	if (amp->faulted)
+		return -EIO;
+	ret = regmap_update_bits(amp->aw_dev.regmap, AW88461_I2SCTRL1,
+				 GENMASK(9, 0), FIELD_PREP(GENMASK(7, 6), width) |
+				 FIELD_PREP(GENMASK(5, 4), frame) | 8);
+	return ret ? aw88461_fault(amp, ret) : 0;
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
+	if (amp->faulted)
+		return -EIO;
+	if (amp->volume == volume)
+		return 0;
+	if (amp->powered) {
+		ret = aw88461_set_volume(amp, amp->profile_volume + 1023 - volume);
+		if (ret)
+			return aw88461_fault(amp, ret);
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

