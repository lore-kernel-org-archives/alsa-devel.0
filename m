Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3EA606A320
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Si/zGkR+;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=TSAktJmb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 09462601E9;
	Wed, 16 Dec 2026 18:01:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 09462601E9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440510;
	bh=+qYftYprDLTm8q/vBFz4rqEbsUFujktebKJbRQ3TvxI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=Si/zGkR+bHgFUwkyXRdLj+YxqXYw/y7zZXhUpLqZKYkzplsJEqT1T6wxAIqiI6uA1
	 +dXTKEv6tDHVBT69bijt2DD+qqKZoagdLTE0XIkIy1knPi/6xo3HvnfxPCbtCVQ2Mx
	 fFqLx6WAD/HqjWFe4UTscwf82oio8jYaiMmQOArc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7A6DDF806C5; Wed, 16 Dec 2026 18:01:16 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4BFDCF806C6;
	Wed, 16 Dec 2026 18:01:16 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8B136F804D6; Thu, 10 Dec 2026 10:24:07 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=none smtp.remote-ip=115.236.127.157
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796894643;
	b=ZG6OaRw3B1E2Yue56M7cpO2VVQSSv30Wdc6w+4oTlZStIDQ0lyXXCyb+HT3TGX3uHu0x
	 9rKi4H3xs+P1PviKOxXGDX4P8BjemVAEEHoMJwHmoIIKNN7XnTPIWzhoSmCRxcU4pyipd
	 Sb3tusS3gbQIVRJgypJp283pWAerpoTcQMNWPBGe8UM1EznbFpxS6VrJmmvN0gWm3NG9a
	 AH9KmwtcNeaP/+ZB49TnNRLINVjvn+2ITffu/QvT8gneztJDi8t9X3mm7I8h/SrrrTZ6T
	 WFxIBBxwJZWjRp1XNa1U11yOInoRqD/g05vu0YvLMgsVRff5ZozS5+ytKUYTlMH5D6g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796894643;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=+qYftYprDLTm8q/vBFz4rqEbsUFujktebKJbRQ3TvxI=;
	b=lIWRO3ltyGkwKWIrMPjHmErKMuOf6VFgh0Pi9RDBVznOi+gaeLCtAq4zF6NI1w1uVrgt
	 0+INTMkgk8S9Cr5izQdPq3bP5EbAPIGh3XVRChy3pLyn9h2l375n4CCa0HYixbU8qYdzV
	 NwowaUc0JNWskzKMDLe+2HaWcWGC/arZHRaRqt8vl3x8+YdwIzhaagGV0vDS3mi97buIL
	 QvQx3oK3WeQ7YuksLgieTIZUVvl7zfLIzTPILn4YowqxX1JVWLGaRiqRpJmpjAGhAkqaR
	 SKfBZ82YyJJJTcoZvs4F5RXYNzJLMr0dWdhay/Cbixey8ZdK+366WMQKFOaNpjP4Oew==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=TSAktJmb;
	arc=none smtp.remote-ip=115.236.127.157
Received: from mail-m127157.xmail.ntesmail.com
 (mail-m127157.xmail.ntesmail.com [115.236.127.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BDF1AF8001D
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 10:23:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BDF1AF8001D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=TSAktJmb
Received: from Wangqianghua.localdomain (unknown [163.125.217.35])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7070f354a;
	Thu, 10 Dec 2026 17:23:51 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH v5] ASoC: codecs: factor Senary SDCA helpers out of sn624x
Date: Thu, 10 Dec 2026 17:23:49 +0800
Message-ID: <20261210092349.796559-1-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25f44277109d8kunmb37df03e1b850b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTUlLVkpMGBlKGRgaT05MQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKTUhVSklOVUlKTFVITllXWRYaDxIVHRRZQVlPS0hVSk
	tISk9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=TSAktJmbUPfaV94EHfFjul5Dho2N3xG7lZxvq3XNak4nPEG9BD+0Hh/3rU2YX2t29J1+SODyup1t4kM5qpnAQHWLMUxjUTEJteyofLrNZAIbvAdmgORenved0O6tfO6E+kEaauhRq/vL7tFxs1GZ9vKtXWhXZ0ZqCtJft7vmXgc=;
 c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=fnFXHib8GqxKEYuXGJJ92tDSLAb5Oplw45FyTJ27tPg=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: PDZIB2VHB7EARTFEXFXCIGL52UMZHWPA
X-Message-ID-Hash: PDZIB2VHB7EARTFEXFXCIGL52UMZHWPA
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:01:08 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/PDZIB2VHB7EARTFEXFXCIGL52UMZHWPA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Move shared SDCA SoundWire helpers (PDE/FU DAPM, IRQ mask/flush,
DisCo MIC probe, ACPI init-table writes, regmap resume) into
senary-sdca-sdw-common.c and switch the in-tree SN624x driver to
use them. Intended no functional change for SN624x.

Add snd-soc-senary-sdca-sdw-common (EXPORT_SYMBOL_GPL), selected by
SND_SOC_SN624X_SDCA_SDW, matching the snd-soc-rt-sdw-common pattern.

v5: address review feedback on common module linkage, PDE REQUESTED_PS
handling, resume wait/sync error paths, ALERT-time IRQ masking, and
removal of unused helpers.

Step 1 per Mark Brown / Pierre-Louis Bossart: factor shared code out of
in-tree SN624x first; SN622x codec, sdw_utils, and ACPI machines will
follow in separate postings.

Base: 4e6ecc281 (in-tree SN624x maintenance already on mainline for 7.5).

Build-tested: x86_64, make M=sound/soc/codecs sn624x-sdca-sdw.o
senary-sdca-sdw-common.o (CONFIG_SND_SOC_SN624X_SDCA_SDW=m)

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 MAINTAINERS                               |   1 +
 sound/soc/codecs/Kconfig                  |  11 +-
 sound/soc/codecs/Makefile                 |   2 +
 sound/soc/codecs/senary-sdca-sdw-common.c | 386 ++++++++++++++++++++++
 sound/soc/codecs/senary-sdca-sdw-common.h |  67 ++++
 sound/soc/codecs/sn624x-sdca-sdw.c        | 311 +++--------------
 6 files changed, 514 insertions(+), 264 deletions(-)
 create mode 100644 sound/soc/codecs/senary-sdca-sdw-common.c
 create mode 100644 sound/soc/codecs/senary-sdca-sdw-common.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315..11f23e9ef 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30953,6 +30953,7 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git
 F:	sound/hda/codecs/senarytech.c
 F:	sound/soc/codecs/sn624x*
+F:	sound/soc/codecs/senary-sdca-sdw-common*
 F:	sound/soc/sdw_utils/soc_sdw_senary*
 
 ZTE DINGHAI ETHERNET DRIVER
diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index ba59dabee..00d6a61e5 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -2113,17 +2113,26 @@ config SND_SOC_SMA1307
 	  If you are using a system with an SMA1307 amplifier connected
 	  via I2C, enable this option.
 
+config SND_SOC_SENARY_SDCA_SDW_COMMON
+	tristate
+	depends on SND_SOC_SDCA
+	depends on SOUNDWIRE
+	default y if SND_SOC_SN624X_SDCA_SDW=y
+	default m if SND_SOC_SN624X_SDCA_SDW=m
+
 config SND_SOC_SN624X_SDCA_SDW
 	tristate "Senary SN624x SDCA Codec - SDW"
 	depends on SND_SOC_SDCA
 	depends on SOUNDWIRE
 	select REGMAP_SOUNDWIRE
 	select REGMAP_SOUNDWIRE_MBQ
+	select SND_SOC_SENARY_SDCA_SDW_COMMON
 	help
 	  Enable support for Senary SN624x SDCA SoundWire codecs.
 	  These multi-function devices provide headset jack, speaker
 	  amplifier, and digital microphone endpoints on the SoundWire
-	  bus.
+	  bus. PDE/FU DAPM, SDCA IRQ flush, and ACPI init-table helpers
+	  are in the snd-soc-senary-sdca-sdw-common module.
 
 config SND_SOC_SPDIF
 	tristate "S/PDIF CODEC"
diff --git a/sound/soc/codecs/Makefile b/sound/soc/codecs/Makefile
index 3826f9e4f..73b1189b6 100644
--- a/sound/soc/codecs/Makefile
+++ b/sound/soc/codecs/Makefile
@@ -303,6 +303,7 @@ snd-soc-sigmadsp-regmap-y := sigmadsp-regmap.o
 snd-soc-si476x-y := si476x.o
 snd-soc-sma1303-y := sma1303.o
 snd-soc-sma1307-y := sma1307.o
+snd-soc-senary-sdca-sdw-common-y := senary-sdca-sdw-common.o
 snd-soc-sn624x-sdca-y := sn624x-sdca-sdw.o
 snd-soc-spdif-tx-y := spdif_transmitter.o
 snd-soc-spdif-rx-y := spdif_receiver.o
@@ -748,6 +749,7 @@ obj-$(CONFIG_SND_SOC_SIGMADSP_REGMAP)	+= snd-soc-sigmadsp-regmap.o
 obj-$(CONFIG_SND_SOC_SI476X)	+= snd-soc-si476x.o
 obj-$(CONFIG_SND_SOC_SMA1303)	+= snd-soc-sma1303.o
 obj-$(CONFIG_SND_SOC_SMA1307)	+= snd-soc-sma1307.o
+obj-$(CONFIG_SND_SOC_SENARY_SDCA_SDW_COMMON) += snd-soc-senary-sdca-sdw-common.o
 obj-$(CONFIG_SND_SOC_SN624X_SDCA_SDW)    += snd-soc-sn624x-sdca.o
 obj-$(CONFIG_SND_SOC_SPDIF)	+= snd-soc-spdif-rx.o snd-soc-spdif-tx.o
 obj-$(CONFIG_SND_SOC_SRC4XXX)	+= snd-soc-src4xxx.o
diff --git a/sound/soc/codecs/senary-sdca-sdw-common.c b/sound/soc/codecs/senary-sdca-sdw-common.c
new file mode 100644
index 000000000..1c26aad66
--- /dev/null
+++ b/sound/soc/codecs/senary-sdca-sdw-common.c
@@ -0,0 +1,386 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Senary SDCA SoundWire bus helpers (PDE, FU DAPM, SDCA IRQ flush, DisCo MIC).
+ */
+
+#include <linux/compiler.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/errno.h>
+#include <linux/module.h>
+#include <linux/regmap.h>
+#include <linux/soundwire/sdw.h>
+#include <linux/soundwire/sdw_registers.h>
+#include <linux/soundwire/sdw_type.h>
+
+#include <sound/sdca_asoc.h>
+#include <sound/sdca_function.h>
+#include <sound/sdca_regmap.h>
+#include <sound/soc.h>
+#include <sound/soc-dapm.h>
+
+#include "senary-sdca-sdw-common.h"
+
+static bool senary_sdca_slave_bus_ready(const struct sdw_slave *slave)
+{
+	enum sdw_slave_status status;
+
+	if (!slave)
+		return false;
+
+	status = READ_ONCE(slave->status);
+	return status == SDW_SLAVE_ATTACHED || status == SDW_SLAVE_ALERT;
+}
+
+const char *senary_sdca_status_str(enum sdw_slave_status status)
+{
+	switch (status) {
+	case SDW_SLAVE_UNATTACHED:
+		return "UNATTACHED";
+	case SDW_SLAVE_ATTACHED:
+		return "ATTACHED";
+	case SDW_SLAVE_ALERT:
+		return "ALERT";
+	case SDW_SLAVE_RESERVED:
+		return "RESERVED";
+	default:
+		return "UNKNOWN";
+	}
+}
+EXPORT_SYMBOL_GPL(senary_sdca_status_str);
+
+bool senary_sdca_disco_omits_mic(const struct sdw_slave *slave,
+				  unsigned int mic_func_adr)
+{
+	int i;
+
+	if (!slave->sdca_data.interface_revision ||
+	    !slave->sdca_data.num_functions)
+		return false;
+
+	for (i = 0; i < slave->sdca_data.num_functions; i++) {
+		const struct sdca_function_desc *desc = &slave->sdca_data.function[i];
+
+		if (desc->adr == mic_func_adr)
+			return false;
+		switch (desc->type) {
+		case SDCA_FUNCTION_TYPE_SMART_MIC:
+		case SDCA_FUNCTION_TYPE_SIMPLE_MIC:
+			return false;
+		default:
+			break;
+		}
+	}
+	return true;
+}
+EXPORT_SYMBOL_GPL(senary_sdca_disco_omits_mic);
+
+void senary_sdca_irq_mask_all(struct sdw_slave *slave)
+{
+	if (!slave || !senary_sdca_slave_bus_ready(slave))
+		return;
+
+	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK1, 0);
+	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK2, 0);
+	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK3, 0);
+	sdw_write_no_pm(slave, SDW_SCP_SDCA_INTMASK4, 0);
+}
+EXPORT_SYMBOL_GPL(senary_sdca_irq_mask_all);
+
+int senary_sdca_flush_pending_irqs(struct sdw_slave *slave,
+				   struct device *dev,
+				   const char *log_prefix,
+				   unsigned int *scp_stat1,
+				   unsigned int *scp_stat2)
+{
+	int ret, stat = 0;
+	int count = 0;
+	const int retry = 3;
+	unsigned int stat1 = 0;
+	unsigned int stat2 = 0;
+
+	if (!slave)
+		return 0;
+
+	ret = sdw_read_no_pm(slave, SDW_SCP_SDCA_INT1);
+	if (ret < 0)
+		return ret;
+	if (scp_stat1)
+		*scp_stat1 = ret;
+
+	ret = sdw_read_no_pm(slave, SDW_SCP_SDCA_INT2);
+	if (ret < 0)
+		return ret;
+	if (scp_stat2)
+		*scp_stat2 = ret;
+
+	do {
+		ret = sdw_read_no_pm(slave, SDW_SCP_SDCA_INT1);
+		if (ret < 0)
+			return ret;
+		if (ret & SDW_SCP_SDCA_INTMASK_SDCA_0) {
+			ret = sdw_write_no_pm(slave, SDW_SCP_SDCA_INT1,
+					      SDW_SCP_SDCA_INTMASK_SDCA_0);
+			if (ret < 0)
+				return ret;
+		}
+
+		ret = sdw_read_no_pm(slave, SDW_SCP_SDCA_INT2);
+		if (ret < 0)
+			return ret;
+		if (ret & SDW_SCP_SDCA_INTMASK_SDCA_8) {
+			ret = sdw_write_no_pm(slave, SDW_SCP_SDCA_INT2,
+					      SDW_SCP_SDCA_INTMASK_SDCA_8);
+			if (ret < 0)
+				return ret;
+		}
+
+		ret = sdw_read_no_pm(slave, SDW_SCP_SDCA_INT1);
+		if (ret < 0)
+			return ret;
+		stat1 = ret & SDW_SCP_SDCA_INTMASK_SDCA_0;
+
+		ret = sdw_read_no_pm(slave, SDW_SCP_SDCA_INT2);
+		if (ret < 0)
+			return ret;
+		stat2 = ret & SDW_SCP_SDCA_INTMASK_SDCA_8;
+
+		stat = stat1 || stat2;
+		count++;
+	} while (stat != 0 && count < retry);
+
+	if (stat && dev && log_prefix)
+		dev_warn(dev, "%s: SDCA IRQ flush incomplete (stat=%u)\n",
+			 log_prefix, stat);
+
+	return stat ? -EBUSY : 0;
+}
+EXPORT_SYMBOL_GPL(senary_sdca_flush_pending_irqs);
+
+static int senary_sdca_pde_request_ps(struct device *dev, struct regmap *regmap,
+			       unsigned int fun, unsigned int ent,
+			       unsigned int ps,
+			       const struct senary_sdca_pde_ps_cfg *cfg,
+			       const char *log_prefix)
+{
+	const struct sdca_pde_delay delays[] = {
+		{ .from_ps = SDCA_PDE_PS0, .to_ps = SDCA_PDE_PS3,
+		  .us = cfg->poll_budget_us },
+		{ .from_ps = SDCA_PDE_PS3, .to_ps = SDCA_PDE_PS0,
+		  .us = cfg->poll_budget_us },
+		{ .from_ps = SDCA_PDE_PS1, .to_ps = SDCA_PDE_PS0,
+		  .us = cfg->poll_budget_us },
+		{ .from_ps = SDCA_PDE_PS2, .to_ps = SDCA_PDE_PS0,
+		  .us = cfg->poll_budget_us },
+		{ .from_ps = SDCA_PDE_PS0, .to_ps = SDCA_PDE_PS0,
+		  .us = cfg->poll_budget_us },
+		{ .from_ps = SDCA_PDE_PS3, .to_ps = SDCA_PDE_PS3,
+		  .us = cfg->poll_budget_us },
+	};
+	unsigned int req = SDW_SDCA_CTL(fun, ent, SDCA_CTL_PDE_REQUESTED_PS, 0);
+	unsigned int act = SDW_SDCA_CTL(fun, ent, SDCA_CTL_PDE_ACTUAL_PS, 0);
+	unsigned int from_ps = cfg->ps_sleep;
+	int ret;
+
+	ret = regmap_read(regmap, act, &from_ps);
+	if (ret < 0) {
+		dev_warn(dev,
+			 "%s: PDE fun=%u ent=0x%x ACTUAL_PS read failed (%d)\n",
+			 log_prefix, fun, ent, ret);
+		from_ps = (ps == cfg->ps_active) ? cfg->ps_sleep : cfg->ps_active;
+	} else {
+		from_ps &= 0xffu;
+	}
+
+	/*
+	 * Always write REQUESTED_PS: ACTUAL_PS is volatile while REQUESTED_PS
+	 * is cached; skipping when ACTUAL_PS already equals @ps can leave the
+	 * cache (and hardware request) at a prior PS3 after PRE_PMD.
+	 */
+	ret = regmap_write(regmap, req, ps);
+	if (ret < 0) {
+		dev_warn(dev,
+			 "%s: PDE fun=%u ent=0x%x REQUESTED_PS=%u write failed (%d)\n",
+			 log_prefix, fun, ent, ps, ret);
+		return ret;
+	}
+
+	ret = sdca_asoc_pde_poll_actual_ps(regmap, fun, ent,
+					   from_ps, ps,
+					   delays, ARRAY_SIZE(delays));
+	if (ret < 0)
+		dev_warn(dev,
+			 "%s: PDE fun=%u ent=0x%x ACTUAL_PS poll failed (%d; want %u)\n",
+			 log_prefix, fun, ent, ret, ps);
+	return ret;
+}
+
+int senary_sdca_dapm_pde_event(struct snd_soc_dapm_widget *w,
+			       struct snd_kcontrol *kcontrol, int event,
+			       unsigned int fun, unsigned int ent,
+			       struct regmap *regmap,
+			       const struct senary_sdca_pde_ps_cfg *cfg,
+			       const char *log_prefix)
+{
+	struct snd_soc_component *component =
+		snd_soc_dapm_to_component(w->dapm);
+	struct device *dev = component->dev;
+	int ret;
+
+	if (!regmap)
+		return -ENODEV;
+
+	switch (event) {
+	case SND_SOC_DAPM_POST_PMU:
+		ret = senary_sdca_pde_request_ps(dev, regmap, fun, ent,
+						 cfg->ps_active, cfg,
+						 log_prefix);
+		if (ret < 0)
+			dev_warn(dev,
+				 "%s: DAPM %s PDE fun=%u ent=0x%x -> active failed (%d)\n",
+				 log_prefix, w->name, fun, ent, ret);
+		break;
+	case SND_SOC_DAPM_PRE_PMD:
+		ret = senary_sdca_pde_request_ps(dev, regmap, fun, ent,
+						 cfg->ps_sleep, cfg,
+						 log_prefix);
+		if (ret < 0)
+			dev_warn(dev,
+				 "%s: DAPM %s PDE fun=%u ent=0x%x -> sleep failed (%d)\n",
+				 log_prefix, w->name, fun, ent, ret);
+		break;
+	default:
+		return 0;
+	}
+	return ret;
+}
+EXPORT_SYMBOL_GPL(senary_sdca_dapm_pde_event);
+
+int senary_sdca_fu_mute_event(struct snd_soc_dapm_widget *w,
+			      struct snd_kcontrol *kcontrol, int event,
+			      struct regmap *regmap,
+			      unsigned int mute_l, unsigned int mute_r,
+			      unsigned int vol_l, unsigned int vol_r,
+			      unsigned int vol_val, bool unmute_on_pmu,
+			      const struct senary_sdca_fu_dapm_cfg *fu,
+			      const char *log_prefix)
+{
+	struct snd_soc_component *component =
+		snd_soc_dapm_to_component(w->dapm);
+	struct device *dev = component->dev;
+	int ret;
+
+	if (!regmap)
+		return -ENODEV;
+
+	switch (event) {
+	case SND_SOC_DAPM_POST_PMU:
+		if (vol_l) {
+			ret = regmap_write(regmap, vol_l, vol_val);
+			if (ret < 0)
+				dev_warn(dev, "%s: DAPM %s vol(L) failed (%d)\n",
+					 log_prefix, w->name, ret);
+		}
+		if (vol_r) {
+			ret = regmap_write(regmap, vol_r, vol_val);
+			if (ret < 0)
+				dev_warn(dev, "%s: DAPM %s vol(R) failed (%d)\n",
+					 log_prefix, w->name, ret);
+		}
+		if (unmute_on_pmu) {
+			ret = regmap_write(regmap, mute_l, 0);
+			if (ret < 0)
+				dev_warn(dev, "%s: DAPM %s unmute(L) failed (%d)\n",
+					 log_prefix, w->name, ret);
+			if (mute_r) {
+				ret = regmap_write(regmap, mute_r, 0);
+				if (ret < 0)
+					dev_warn(dev,
+						 "%s: DAPM %s unmute(R) failed (%d)\n",
+						 log_prefix, w->name, ret);
+			}
+		}
+		break;
+	case SND_SOC_DAPM_PRE_PMD:
+		ret = regmap_write(regmap, mute_l, fu->mute_on);
+		if (ret < 0)
+			dev_warn(dev, "%s: DAPM %s mute(L) failed (%d)\n",
+				 log_prefix, w->name, ret);
+		if (mute_r) {
+			ret = regmap_write(regmap, mute_r, fu->mute_on);
+			if (ret < 0)
+				dev_warn(dev, "%s: DAPM %s mute(R) failed (%d)\n",
+					 log_prefix, w->name, ret);
+		}
+		usleep_range(fu->route_after_mute_min_us,
+			     fu->route_after_mute_max_us);
+		break;
+	default:
+		break;
+	}
+	return 0;
+}
+EXPORT_SYMBOL_GPL(senary_sdca_fu_mute_event);
+
+int senary_sdca_write_init_table(struct device *dev, struct regmap *regmap,
+				 struct sdca_function_data *fn,
+				 const char *label, const char *log_prefix)
+{
+	int ret;
+
+	if (!fn || !fn->num_init_table)
+		return -ENOENT;
+
+	ret = sdca_regmap_write_init(dev, regmap, fn);
+	if (ret < 0) {
+		dev_warn(dev,
+			 "%s: %s function-initialization-table write failed (%d)\n",
+			 log_prefix, label, ret);
+		return ret;
+	}
+
+	dev_dbg(dev, "%s: applied %s function-initialization-table (%d writes)\n",
+		log_prefix, label, fn->num_init_table);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(senary_sdca_write_init_table);
+
+int senary_sdca_regmap_resume(struct device *dev, struct sdw_slave *slave,
+			      struct regmap *regmap, bool first_hw_init,
+			      unsigned int probe_timeout_ms,
+			      const char *log_prefix)
+{
+	int ret;
+
+	if (!first_hw_init)
+		return 0;
+
+	dev_dbg(dev, "%s: resume: unattach_request=%u status=%s\n",
+		log_prefix, slave->unattach_request,
+		senary_sdca_status_str(slave->status));
+
+	/*
+	 * Always wait for bus re-init (rt722-sdca pattern): handles
+	 * UNATTACHED without unattach_request after sync-loss / peripheral reset.
+	 */
+	ret = sdw_slave_wait_for_init(slave, probe_timeout_ms);
+	if (ret)
+		return ret;
+
+	regcache_cache_only(regmap, false);
+
+	ret = regcache_sync(regmap);
+	if (ret < 0) {
+		regcache_cache_only(regmap, true);
+		regcache_mark_dirty(regmap);
+		return ret;
+	}
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(senary_sdca_regmap_resume);
+
+MODULE_DESCRIPTION("Senary SDCA SoundWire codec common helpers");
+MODULE_AUTHOR("Senary Semiconductor Corp.");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("SND_SOC_SDCA");
\ No newline at end of file
diff --git a/sound/soc/codecs/senary-sdca-sdw-common.h b/sound/soc/codecs/senary-sdca-sdw-common.h
new file mode 100644
index 000000000..63b36576b
--- /dev/null
+++ b/sound/soc/codecs/senary-sdca-sdw-common.h
@@ -0,0 +1,67 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Senary SDCA SoundWire helpers shared by Senary SDCA SoundWire codec drivers.
+ */
+#ifndef __SENARY_SDCA_SDW_COMMON_H__
+#define __SENARY_SDCA_SDW_COMMON_H__
+
+#include <linux/device.h>
+#include <linux/soundwire/sdw.h>
+#include <sound/sdca.h>
+#include <sound/soc.h>
+#include <sound/soc-dapm.h>
+
+struct regmap;
+struct sdca_function_data;
+
+struct senary_sdca_pde_ps_cfg {
+	unsigned int ps_active;
+	unsigned int ps_sleep;
+	unsigned int poll_budget_us;
+};
+
+struct senary_sdca_fu_dapm_cfg {
+	unsigned int mute_on;
+	unsigned int route_after_mute_min_us;
+	unsigned int route_after_mute_max_us;
+};
+
+const char *senary_sdca_status_str(enum sdw_slave_status status);
+
+bool senary_sdca_disco_omits_mic(const struct sdw_slave *slave,
+				  unsigned int mic_func_adr);
+
+void senary_sdca_irq_mask_all(struct sdw_slave *slave);
+
+int senary_sdca_flush_pending_irqs(struct sdw_slave *slave,
+				   struct device *dev,
+				   const char *log_prefix,
+				   unsigned int *scp_stat1,
+				   unsigned int *scp_stat2);
+
+int senary_sdca_dapm_pde_event(struct snd_soc_dapm_widget *w,
+			       struct snd_kcontrol *kcontrol, int event,
+			       unsigned int fun, unsigned int ent,
+			       struct regmap *regmap,
+			       const struct senary_sdca_pde_ps_cfg *cfg,
+			       const char *log_prefix);
+
+int senary_sdca_fu_mute_event(struct snd_soc_dapm_widget *w,
+			      struct snd_kcontrol *kcontrol, int event,
+			      struct regmap *regmap,
+			      unsigned int mute_l, unsigned int mute_r,
+			      unsigned int vol_l, unsigned int vol_r,
+			      unsigned int vol_val, bool unmute_on_pmu,
+			      const struct senary_sdca_fu_dapm_cfg *fu,
+			      const char *log_prefix);
+
+int senary_sdca_write_init_table(struct device *dev, struct regmap *regmap,
+				 struct sdca_function_data *fn,
+				 const char *label, const char *log_prefix);
+
+int senary_sdca_regmap_resume(struct device *dev, struct sdw_slave *slave,
+			      struct regmap *regmap, bool first_hw_init,
+			      unsigned int probe_timeout_ms,
+			      const char *log_prefix);
+
+#endif /* __SENARY_SDCA_SDW_COMMON_H__ */
\ No newline at end of file
diff --git a/sound/soc/codecs/sn624x-sdca-sdw.c b/sound/soc/codecs/sn624x-sdca-sdw.c
index 8959b447f..848448d45 100644
--- a/sound/soc/codecs/sn624x-sdca-sdw.c
+++ b/sound/soc/codecs/sn624x-sdca-sdw.c
@@ -31,8 +31,11 @@
 #include <sound/soc-dapm.h>
 
 #include "sn624x-sdca.h"
+#include "senary-sdca-sdw-common.h"
 
-/* Resume wait after bus re-enumeration (rt722-style probe timeout) */
+#define SN624X_LOG_PREFIX	"sn624x"
+
+/* Resume wait after bus re-enumeration */
 #define SN624X_PROBE_TIMEOUT_MS			5000U
 #define SN624X_PWR_D0				SDCA_PDE_PS0
 #define SN624X_PWR_D3				SDCA_PDE_PS3
@@ -43,6 +46,18 @@
  */
 #define SN624X_PDE_PS_POLL_BUDGET_US		2000000U
 
+static const struct senary_sdca_pde_ps_cfg sn624x_pde_cfg = {
+	.ps_active = SN624X_PWR_D0,
+	.ps_sleep = SN624X_PWR_D3,
+	.poll_budget_us = SN624X_PDE_PS_POLL_BUDGET_US,
+};
+
+static const struct senary_sdca_fu_dapm_cfg sn624x_fu_cfg = {
+	.mute_on = SN624X_MUTE_ON,
+	.route_after_mute_min_us = SN624X_ROUTE_AFTER_MUTE_US_MIN,
+	.route_after_mute_max_us = SN624X_ROUTE_AFTER_MUTE_US_MAX,
+};
+
 /*
  * Prefer ACPI mipi-sdca-function-initialization-table via
  * sdca_regmap_write_init(). If absent or DisCo parse is incomplete,
@@ -180,15 +195,7 @@ static int sn624x_uaj_ge35_apply_detected_mode(struct device *dev,
 	SDW_SDCA_CTL(SN624X_FUNC_NUM_SPEAKER_AMP, SN624X_SDCA_ENT_ENTITY0, \
 		     SN624X_SDCA_CTL_FUNCTION_STATUS, 0)
 /*
- * Write REQUESTED_PS then poll ACTUAL_PS with the shared SDCA helper
- * (sdca_asoc_pde_poll_actual_ps). Caller must not hand-roll ACTUAL_PS waits.
- */
-static int sn624x_pde_request_ps(struct device *dev, struct regmap *regmap,
-				 unsigned int fun, unsigned int ent,
-				 unsigned int ps);
-
-/*
- * DAPM PDE supplies (rt711/rt712 style): write REQUESTED_PS then poll ACTUAL_PS.
+ * DAPM PDE supplies: write REQUESTED_PS then poll ACTUAL_PS.
  * Mute-before-D3 is handled by FU widget PRE_PMD, which runs before SUPPLY PRE_PMD
  * when the FU lists the PDE as a dependency.
  */
@@ -200,33 +207,13 @@ static int sn624x_dapm_pde_event(struct snd_soc_dapm_widget *w,
 		snd_soc_dapm_to_component(w->dapm);
 	struct sn624x_sdca_priv *sn624x =
 		snd_soc_component_get_drvdata(component);
-	struct device *dev = component->dev;
-	int ret;
 
 	if (!sn624x || !sn624x->regmap)
 		return -ENODEV;
 
-	switch (event) {
-	case SND_SOC_DAPM_POST_PMU:
-		ret = sn624x_pde_request_ps(dev, sn624x->regmap, fun, ent,
-					    SN624X_PWR_D0);
-		if (ret < 0)
-			dev_warn(dev,
-				 "sn624x: DAPM %s PDE fun=%u ent=0x%x -> PS0 failed (%d)\n",
-				 w->name, fun, ent, ret);
-		break;
-	case SND_SOC_DAPM_PRE_PMD:
-		ret = sn624x_pde_request_ps(dev, sn624x->regmap, fun, ent,
-					    SN624X_PWR_D3);
-		if (ret < 0)
-			dev_warn(dev,
-				 "sn624x: DAPM %s PDE fun=%u ent=0x%x -> PS3 failed (%d)\n",
-				 w->name, fun, ent, ret);
-		break;
-	default:
-		return 0;
-	}
-	return ret;
+	return senary_sdca_dapm_pde_event(w, kcontrol, event, fun, ent,
+					  sn624x->regmap, &sn624x_pde_cfg,
+					  SN624X_LOG_PREFIX);
 }
 
 static int sn624x_pde_hp_event(struct snd_soc_dapm_widget *w,
@@ -271,56 +258,13 @@ static int sn624x_fu_mute_event(struct snd_soc_dapm_widget *w,
 		snd_soc_dapm_to_component(w->dapm);
 	struct sn624x_sdca_priv *sn624x =
 		snd_soc_component_get_drvdata(component);
-	struct device *dev = component->dev;
-	int ret;
 
 	if (!sn624x || !sn624x->regmap)
 		return -ENODEV;
 
-	switch (event) {
-	case SND_SOC_DAPM_POST_PMU:
-		if (vol_l) {
-			ret = regmap_write(sn624x->regmap, vol_l, vol_val);
-			if (ret < 0)
-				dev_warn(dev, "sn624x: DAPM %s vol(L) failed (%d)\n",
-					 w->name, ret);
-		}
-		if (vol_r) {
-			ret = regmap_write(sn624x->regmap, vol_r, vol_val);
-			if (ret < 0)
-				dev_warn(dev, "sn624x: DAPM %s vol(R) failed (%d)\n",
-					 w->name, ret);
-		}
-		ret = regmap_write(sn624x->regmap, mute_l, 0);
-		if (ret < 0)
-			dev_warn(dev, "sn624x: DAPM %s unmute(L) failed (%d)\n",
-				 w->name, ret);
-		if (mute_r) {
-			ret = regmap_write(sn624x->regmap, mute_r, 0);
-			if (ret < 0)
-				dev_warn(dev, "sn624x: DAPM %s unmute(R) failed (%d)\n",
-					 w->name, ret);
-		}
-		break;
-	case SND_SOC_DAPM_PRE_PMD:
-		/* Mute and settle before PDE SUPPLY PRE_PMD takes the domain to PS3 */
-		ret = regmap_write(sn624x->regmap, mute_l, SN624X_MUTE_ON);
-		if (ret < 0)
-			dev_warn(dev, "sn624x: DAPM %s mute(L) failed (%d)\n",
-				 w->name, ret);
-		if (mute_r) {
-			ret = regmap_write(sn624x->regmap, mute_r, SN624X_MUTE_ON);
-			if (ret < 0)
-				dev_warn(dev, "sn624x: DAPM %s mute(R) failed (%d)\n",
-					 w->name, ret);
-		}
-		usleep_range(SN624X_ROUTE_AFTER_MUTE_US_MIN,
-			     SN624X_ROUTE_AFTER_MUTE_US_MAX);
-		break;
-	default:
-		break;
-	}
-	return 0;
+	return senary_sdca_fu_mute_event(w, kcontrol, event, sn624x->regmap,
+					 mute_l, mute_r, vol_l, vol_r, vol_val,
+					 true, &sn624x_fu_cfg, SN624X_LOG_PREFIX);
 }
 
 static int sn624x_fu_hp_event(struct snd_soc_dapm_widget *w,
@@ -371,57 +315,6 @@ static int sn624x_fu_dmic_event(struct snd_soc_dapm_widget *w,
 				    SN624X_VOL_Q78(6, 0));
 }
 
-static int sn624x_pde_request_ps(struct device *dev, struct regmap *regmap,
-				 unsigned int fun, unsigned int ent,
-				 unsigned int ps)
-{
-	static const struct sdca_pde_delay delays[] = {
-		{ .from_ps = SDCA_PDE_PS0, .to_ps = SDCA_PDE_PS3,
-		  .us = SN624X_PDE_PS_POLL_BUDGET_US },
-		{ .from_ps = SDCA_PDE_PS3, .to_ps = SDCA_PDE_PS0,
-		  .us = SN624X_PDE_PS_POLL_BUDGET_US },
-		{ .from_ps = SDCA_PDE_PS1, .to_ps = SDCA_PDE_PS0,
-		  .us = SN624X_PDE_PS_POLL_BUDGET_US },
-		{ .from_ps = SDCA_PDE_PS2, .to_ps = SDCA_PDE_PS0,
-		  .us = SN624X_PDE_PS_POLL_BUDGET_US },
-		{ .from_ps = SDCA_PDE_PS0, .to_ps = SDCA_PDE_PS0,
-		  .us = SN624X_PDE_PS_POLL_BUDGET_US },
-		{ .from_ps = SDCA_PDE_PS3, .to_ps = SDCA_PDE_PS3,
-		  .us = SN624X_PDE_PS_POLL_BUDGET_US },
-	};
-	unsigned int req = SDW_SDCA_CTL(fun, ent, SDCA_CTL_PDE_REQUESTED_PS, 0);
-	unsigned int act = SDW_SDCA_CTL(fun, ent, SDCA_CTL_PDE_ACTUAL_PS, 0);
-	unsigned int from_ps = SDCA_PDE_PS3;
-	int ret;
-
-	ret = regmap_read(regmap, act, &from_ps);
-	if (ret < 0) {
-		dev_warn(dev,
-			 "sn624x: PDE fun=%u ent=0x%x ACTUAL_PS read failed (%d)\n",
-			 fun, ent, ret);
-		from_ps = (ps == SN624X_PWR_D0) ? SN624X_PWR_D3 : SN624X_PWR_D0;
-	} else {
-		from_ps &= 0xffu;
-	}
-
-	ret = regmap_write(regmap, req, ps);
-	if (ret < 0) {
-		dev_warn(dev,
-			 "sn624x: PDE fun=%u ent=0x%x REQUESTED_PS=%u write failed (%d)\n",
-			 fun, ent, ps, ret);
-		return ret;
-	}
-
-	ret = sdca_asoc_pde_poll_actual_ps(regmap, fun, ent,
-					   from_ps, ps,
-					   delays, ARRAY_SIZE(delays));
-	if (ret < 0)
-		dev_warn(dev,
-			 "sn624x: PDE fun=%u ent=0x%x ACTUAL_PS poll failed (%d; want %u)\n",
-			 fun, ent, ret, ps);
-	return ret;
-}
-
 static void sn624x_jack_type_from_det_mode(struct sn624x_sdca_priv *sn624x,
 					   unsigned int det_mode)
 {
@@ -466,7 +359,7 @@ static int sn624x_uaj_ge35_select_mode(struct device *dev,
 }
 
 /*
- * Follow DETECTED_MODE → SELECTED_MODE (rt711/rt722 pattern). Never force
+ * Follow DETECTED_MODE → SELECTED_MODE. Never force
  * headset: mic path is only valid when the jack hardware reports one.
  * Also updates sn624x->jack_type from DETECTED_MODE.
  */
@@ -500,22 +393,6 @@ static int sn624x_uaj_ge35_apply_detected_mode(struct device *dev,
 	return sn624x_uaj_ge35_select_mode(dev, sn624x, det_mode);
 }
 
-static const char *sn624x_status_str(enum sdw_slave_status status)
-{
-	switch (status) {
-	case SDW_SLAVE_UNATTACHED:
-		return "UNATTACHED";
-	case SDW_SLAVE_ATTACHED:
-		return "ATTACHED";
-	case SDW_SLAVE_ALERT:
-		return "ALERT";
-	case SDW_SLAVE_RESERVED:
-		return "RESERVED";
-	default:
-		return "UNKNOWN";
-	}
-}
-
 static int sn624x_sdca_mbq_size(struct device *dev, unsigned int reg)
 {
 	if (!SDW_SDCA_VALID_CTL(reg))
@@ -588,21 +465,13 @@ static int sn624x_write_sdca_init_table(struct device *dev,
 {
 	int ret;
 
-	if (!fn || !fn->num_init_table)
-		return -ENOENT;
-
-	ret = sdca_regmap_write_init(dev, sn624x->regmap, fn);
-	if (ret < 0) {
-		dev_warn(dev,
-			 "sn624x: %s function-initialization-table write failed (%d)\n",
-			 label, ret);
-		return ret;
-	}
-
-	dev_info(dev,
-		 "sn624x: applied %s function-initialization-table (%d writes)\n",
-		 label, fn->num_init_table);
-	return 0;
+	ret = senary_sdca_write_init_table(dev, sn624x->regmap, fn, label,
+					   SN624X_LOG_PREFIX);
+	if (ret == 0)
+		dev_info(dev,
+			 "sn624x: applied %s function-initialization-table (%d writes)\n",
+			 label, fn->num_init_table);
+	return ret;
 }
 
 /*
@@ -832,10 +701,7 @@ static void sn624x_sdca_sdca_irq_mask_all(struct sn624x_sdca_priv *sn624x)
 	if (!sn624x->slave)
 		return;
 
-	sdw_write_no_pm(sn624x->slave, SDW_SCP_SDCA_INTMASK1, 0);
-	sdw_write_no_pm(sn624x->slave, SDW_SCP_SDCA_INTMASK2, 0);
-	sdw_write_no_pm(sn624x->slave, SDW_SCP_SDCA_INTMASK3, 0);
-	sdw_write_no_pm(sn624x->slave, SDW_SCP_SDCA_INTMASK4, 0);
+	senary_sdca_irq_mask_all(sn624x->slave);
 	SN624X_DBG(&sn624x->slave->dev,
 		   "SDCA INTMASK1-4 = 0 (all SDCA sources masked)\n");
 }
@@ -1058,30 +924,9 @@ static int sn624x_dmic_apply_defaults(struct device *dev,
 	return sn624x_dmic_oem_fallback_init(dev, sn624x);
 }
 
-/*
- * Return true only when ACPI DisCo is present and lists no MIC function.
- * Without DisCo, return false so the legacy OEM fallback path still runs.
- */
 static bool sn624x_sdca_disco_omits_mic(const struct sdw_slave *slave)
 {
-	int i;
-
-	if (!slave->sdca_data.interface_revision || !slave->sdca_data.num_functions)
-		return false;
-	for (i = 0; i < slave->sdca_data.num_functions; i++) {
-		const struct sdca_function_desc *desc = &slave->sdca_data.function[i];
-
-		if (desc->adr == SN624X_FUNC_NUM_MIC_ARRAY)
-			return false;
-		switch (desc->type) {
-		case SDCA_FUNCTION_TYPE_SMART_MIC:
-		case SDCA_FUNCTION_TYPE_SIMPLE_MIC:
-			return false;
-		default:
-			break;
-		}
-	}
-	return true;
+	return senary_sdca_disco_omits_mic(slave, SN624X_FUNC_NUM_MIC_ARRAY);
 }
 
 static int sn624x_amp_apply_defaults(struct device *dev,
@@ -1220,7 +1065,6 @@ static int sn624x_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 	if (!sn624x->first_hw_init) {
 		/*
 		 * PM runtime is only enabled when a Slave reports as Attached
-		 * (same pattern as rt722).
 		 */
 		pm_runtime_set_autosuspend_delay(dev, 3000);
 		pm_runtime_use_autosuspend(dev);
@@ -1261,7 +1105,7 @@ static int sn624x_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 
 	/*
 	 * Re-attach after bus reset: force a full cache write-back on the
-	 * following resume/sync path (same idea as rt722).
+	 * following resume/sync path
 	 */
 	if (sn624x->first_hw_init)
 		regcache_mark_dirty(sn624x->regmap);
@@ -1281,7 +1125,7 @@ static int sn624x_sdca_io_init(struct device *dev, struct sdw_slave *slave)
 }
 
 /*
- * Bus lifecycle (same as rt722): enumerate → assign dev_num → ATTACHED →
+ * Bus lifecycle: enumerate → assign dev_num → ATTACHED →
  * io_init(). Do not poll enumeration/init around each register access; after
  * unattach, resume uses sdw_slave_wait_for_init() then regcache_sync.
  */
@@ -1293,7 +1137,7 @@ static int sn624x_sdca_update_status(struct sdw_slave *slave,
 	int ret;
 
 	SN624X_DBG(&slave->dev, "update_status: %s hw_init=%d dev_num=%u\n",
-		   sn624x_status_str(status), sn624x->hw_init, slave->dev_num);
+		   senary_sdca_status_str(status), sn624x->hw_init, slave->dev_num);
 
 	if (status == SDW_SLAVE_UNATTACHED) {
 		cancel_delayed_work_sync(&sn624x->jack_detect_work);
@@ -1399,64 +1243,13 @@ static int sn624x_sdca_read_prop(struct sdw_slave *slave)
 static int sn624x_sdca_flush_pending_irqs(struct sn624x_sdca_priv *sn624x,
 					  struct device *dev)
 {
-	int ret, stat = 0;
-	int count = 0;
-	const int retry = 3;
-	unsigned int scp_sdca_stat1, scp_sdca_stat2 = 0;
-
 	if (!sn624x || !sn624x->slave)
 		return 0;
 
-	ret = sdw_read_no_pm(sn624x->slave, SDW_SCP_SDCA_INT1);
-	if (ret < 0)
-		return ret;
-	sn624x->scp_sdca_stat1 = ret;
-
-	ret = sdw_read_no_pm(sn624x->slave, SDW_SCP_SDCA_INT2);
-	if (ret < 0)
-		return ret;
-	sn624x->scp_sdca_stat2 = ret;
-
-	do {
-		ret = sdw_read_no_pm(sn624x->slave, SDW_SCP_SDCA_INT1);
-		if (ret < 0)
-			return ret;
-		if (ret & SDW_SCP_SDCA_INTMASK_SDCA_0) {
-			ret = sdw_write_no_pm(sn624x->slave, SDW_SCP_SDCA_INT1,
-					      SDW_SCP_SDCA_INTMASK_SDCA_0);
-			if (ret < 0)
-				return ret;
-		}
-
-		ret = sdw_read_no_pm(sn624x->slave, SDW_SCP_SDCA_INT2);
-		if (ret < 0)
-			return ret;
-		if (ret & SDW_SCP_SDCA_INTMASK_SDCA_8) {
-			ret = sdw_write_no_pm(sn624x->slave, SDW_SCP_SDCA_INT2,
-					      SDW_SCP_SDCA_INTMASK_SDCA_8);
-			if (ret < 0)
-				return ret;
-		}
-
-		ret = sdw_read_no_pm(sn624x->slave, SDW_SCP_SDCA_INT1);
-		if (ret < 0)
-			return ret;
-		scp_sdca_stat1 = ret & SDW_SCP_SDCA_INTMASK_SDCA_0;
-
-		ret = sdw_read_no_pm(sn624x->slave, SDW_SCP_SDCA_INT2);
-		if (ret < 0)
-			return ret;
-		scp_sdca_stat2 = ret & SDW_SCP_SDCA_INTMASK_SDCA_8;
-
-		stat = scp_sdca_stat1 || scp_sdca_stat2;
-		count++;
-	} while (stat != 0 && count < retry);
-
-	if (stat && dev)
-		dev_warn(dev,
-			 "sn624x: SDCA IRQ flush incomplete (stat=%u)\n", stat);
-
-	return stat ? -EBUSY : 0;
+	return senary_sdca_flush_pending_irqs(sn624x->slave, dev,
+					    SN624X_LOG_PREFIX,
+					    &sn624x->scp_sdca_stat1,
+					    &sn624x->scp_sdca_stat2);
 }
 
 static int sn624x_sdca_interrupt_callback(struct sdw_slave *slave,
@@ -1824,7 +1617,7 @@ static int sn624x_sdca_sdw_probe(struct sdw_slave *slave,
 	int ret;
 
 	SN624X_DBG(&slave->dev, "sdw_probe: dev_num=%u status=%s\n",
-		   slave->dev_num, sn624x_status_str(slave->status));
+		   slave->dev_num, senary_sdca_status_str(slave->status));
 
 	regmap = devm_regmap_init_sdw_mbq_cfg(&slave->dev, slave,
 					      &sn624x_sdca_regmap,
@@ -1912,22 +1705,14 @@ static int sn624x_sdca_regmap_resume(struct device *dev)
 	struct sn624x_sdca_priv *sn624x = dev_get_drvdata(dev);
 	int ret;
 
-	if (!sn624x->first_hw_init)
-		return 0;
-
-	SN624X_DBG(dev, "resume: unattach_request=%u\n", slave->unattach_request);
-	if (slave->unattach_request) {
-		ret = sdw_slave_wait_for_init(slave, SN624X_PROBE_TIMEOUT_MS);
-		if (ret) {
-			sdw_show_ping_status(slave->bus, true);
-			return ret;
-		}
-	}
-
-	regcache_cache_only(sn624x->regmap, false);
-	regcache_sync(sn624x->regmap);
+	ret = senary_sdca_regmap_resume(dev, slave, sn624x->regmap,
+					sn624x->first_hw_init,
+					SN624X_PROBE_TIMEOUT_MS,
+					SN624X_LOG_PREFIX);
+	if (ret < 0)
+		sdw_show_ping_status(slave->bus, true);
 
-	return 0;
+	return ret;
 }
 
 static int sn624x_sdca_dev_resume(struct device *dev)
-- 
2.43.0

