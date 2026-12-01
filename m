Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A04606A327
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Mbnf57hP;
	dkim=pass (1024-bit key) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=GO1R2tFB
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C0B04605A6;
	Wed,  2 Dec 2026 11:53:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C0B04605A6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208808;
	bh=maFHz7TZu2q6DlwDutnOuV2wBKFiBNIV91eJmFB1POM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Mbnf57hP9Wy897LssuNU7ulhYQd9jmJckc54tvZpEK+OiHdG5BNlitt1rEhCrMxVh
	 Jl4KxYQMOgDOR+6Ux9jszPjjL8FlDEcb3XXe2G9K1jpgb/mPKfuyoAcohSJHopFoXA
	 eJU+kyX1wa1lJk19ACo2YMc6ig0C20oJ6s/v/9KY=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 32A8CF89BBE; Wed,  2 Dec 2026 11:38:58 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C717DF89BC9;
	Wed,  2 Dec 2026 11:38:57 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 35392F80589; Tue,  1 Dec 2026 03:56:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=160.236.52.247
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796093813;
	b=QFUGr5/zwVnUg3IRJ4uwLYFYrB3nwSF2MxNnX0Zw41l1PTBrGdkRrqxJIFdf+ZAg3eUl
	 /K54Yv0wK2aJzFd4F6kHj//dtI+L0uWN0U79BD1UqVobCly2HxVreQ7CrQr1zpWr/vp6+
	 dV8kbRREosbIMDcu+ooPOHN/vveYCKCQyoBBbvMtE/9N19lYYBjPXfh6Rn9vjBDXNTRys
	 HW9TyNrlI0q0N6qLGjncL/oFRXufd5B74K8dbws5tXzEYT2YmXZAFf4/gekFyhOUiAbBz
	 AnxWNtuEILgW/dPqP3EDUt80HhgW8276gYyJm1v0ekXovQu5oDNWfwFDU6AQOEDRpHA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796093813;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=maFHz7TZu2q6DlwDutnOuV2wBKFiBNIV91eJmFB1POM=;
	b=lLt+U16XxIK9AKQjXm2fgRIa9/LKpfuLi0tvPEQtJhReULFp465r4nr1AuHOliPSkmB6
	 uMxIOFQZItOrH83KxQN96Tz0aaMeAVaG+v2yvGIocQcQAmcC+iZsl7ZmT7Jh7g6x9unNe
	 G4o7iG0k8Qu1DF0J1YP2TxJ5evO4hw+LO+nC/zaG6h4YptLcBIrRuF10hRHN6Bbqnh/yc
	 jWqwOWZqRYALaRNXkqZ38UYPgl4ynJD8Lj3lwpwxo2MChhDvfaD1optnqbufs2m2q63cV
	 MotGlF/r0Yph4b9BuhIm407Yzs8lnf8rwjfcf/oxP34RaGU7MjHmaZamtAcKYii/51A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=GO1R2tFB;
	arc=none smtp.remote-ip=160.236.52.247
Received: from mail-m16023652247.xmail.ntesmail.com
 (mail-m16023652247.xmail.ntesmail.com [160.236.52.247])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8C047F804E5
	for <alsa-devel@alsa-project.org>; Tue,  1 Dec 2026 03:56:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8C047F804E5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=GO1R2tFB
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 569a2f87e;
	Tue, 1 Dec 2026 10:56:44 +0800 (GMT+08:00)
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
Subject: [PATCH v2 3/3] ASoC: Intel: soc-acpi: add SN622x PTL/NVL SoundWire
 machines
Date: Tue,  1 Dec 2026 10:56:36 +0800
Message-ID: <20261201025636.60506-4-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201025636.60506-1-qianghua.wang@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22f887f5709d8kunmbf374670ce5386
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTR1MVkwfQhkZT09JTk1MTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=GO1R2tFB/krtJ+PcvwVRFsfZylJCQP4wH0KTfPPZj//mU7mKmo1VdXGJSZaIc+CKP6Q1K+I6lBOl3UgD+tg6aTcq4308mVkEzICP3lK2K38Lc2hK6DnUFlpbI6jNb/7JQjBq1rVfXBNCJygRf7pcOGJnN5NVSKjroJmPj/ZhHjo=;
 c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=RFdVZDMvngg4wc6uMd0RTXPiJR1FZa7am6qmaXsal34=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: S5SZ5GAQLNGKQUHSP2QZFXB4BRQXGVDS
X-Message-ID-Hash: S5SZ5GAQLNGKQUHSP2QZFXB4BRQXGVDS
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:35:51 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/S5SZ5GAQLNGKQUHSP2QZFXB4BRQXGVDS/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Add Panther Lake and Nova Lake ACPI tables for Senary SN622x (speaker + DMIC)
using sof-*-dummy.tplg and function topologies, aligned with SN624x bring-up.

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 .../intel/common/soc-acpi-intel-nvl-match.c   |  79 ++++++++++++
 .../intel/common/soc-acpi-intel-ptl-match.c   | 120 ++++++++++++++++++
 2 files changed, 199 insertions(+)

diff --git a/sound/soc/intel/common/soc-acpi-intel-nvl-match.c b/sound/soc/intel/common/soc-acpi-intel-nvl-match.c
index 4a67f6b72..4f0b4aa5d 100644
--- a/sound/soc/intel/common/soc-acpi-intel-nvl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-nvl-match.c
@@ -9,6 +9,7 @@
 #include <sound/soc-acpi.h>
 #include <sound/soc-acpi-intel-match.h>
 #include <sound/soc-acpi-intel-ssp-common.h>
+#include "sof-function-topology-lib.h"
 #include "soc-acpi-intel-sdw-mockup-match.h"
 
 static const struct snd_soc_acpi_codecs nvl_essx_83x6 = {
@@ -66,6 +67,56 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_nvl_machines[] = {
 };
 EXPORT_SYMBOL_GPL(snd_soc_acpi_intel_nvl_machines);
 
+/*
+ * Senary SN622x on NVL: speaker + DMIC (headphone mux external).
+ * Same SDW part_id rules as PTL/codec_info (0x184c/0x6220, 0x1850/0x6224).
+ * Codec on SoundWire link 0, _ADR version nibble 0x3 (like SN624x on MTL).
+ */
+static const struct snd_soc_acpi_endpoint sn622x_endpoints[] = {
+	{
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{
+		.num = 1,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
+#define NVL_SN622X_SINGLE_ADR(_sym, _adr)				\
+static const struct snd_soc_acpi_adr_device _sym[] = {			\
+	{								\
+		.adr = (_adr),						\
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),		\
+		.endpoints = sn622x_endpoints,				\
+		.name_prefix = "sn622x",				\
+	},								\
+}
+
+#define NVL_SN622X_LINK(_sym, _adr_arr)				\
+static const struct snd_soc_acpi_link_adr _sym[] = {			\
+	{								\
+		.mask = BIT(0),						\
+		.num_adr = ARRAY_SIZE(_adr_arr),			\
+		.adr_d = _adr_arr,					\
+	},								\
+	{}								\
+}
+
+NVL_SN622X_SINGLE_ADR(nvl_sn6220_184c_adr, 0x0000300496184c01ull);
+NVL_SN622X_SINGLE_ADR(nvl_sn6220_6220_adr, 0x0000300496622001ull);
+NVL_SN622X_SINGLE_ADR(nvl_sn6224_1850_adr, 0x0000300496185001ull);
+NVL_SN622X_SINGLE_ADR(nvl_sn6224_6224_adr, 0x0000300496622401ull);
+
+NVL_SN622X_LINK(nvl_link_sn6220_184c, nvl_sn6220_184c_adr);
+NVL_SN622X_LINK(nvl_link_sn6220_6220, nvl_sn6220_6220_adr);
+NVL_SN622X_LINK(nvl_link_sn6224_1850, nvl_sn6224_1850_adr);
+NVL_SN622X_LINK(nvl_link_sn6224_6224, nvl_sn6224_6224_adr);
+
 /* this table is used when there is no I2S codec present */
 struct snd_soc_acpi_mach snd_soc_acpi_intel_nvl_sdw_machines[] = {
 	/* mockup tests need to be first */
@@ -87,6 +138,34 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_nvl_sdw_machines[] = {
 		.drv_name = "sof_sdw",
 		.sof_tplg_filename = "sof-nvl-rt715-rt711-rt1308-mono.tplg",
 	},
+	{
+		.link_mask = BIT(0),
+		.links = nvl_link_sn6220_184c,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-nvl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(0),
+		.links = nvl_link_sn6220_6220,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-nvl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(0),
+		.links = nvl_link_sn6224_1850,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-nvl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(0),
+		.links = nvl_link_sn6224_6224,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-nvl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
 	{},
 };
 EXPORT_SYMBOL_GPL(snd_soc_acpi_intel_nvl_sdw_machines);
diff --git a/sound/soc/intel/common/soc-acpi-intel-ptl-match.c b/sound/soc/intel/common/soc-acpi-intel-ptl-match.c
index 467709def..5276e46ac 100644
--- a/sound/soc/intel/common/soc-acpi-intel-ptl-match.c
+++ b/sound/soc/intel/common/soc-acpi-intel-ptl-match.c
@@ -503,6 +503,98 @@ SN624X_PTL_LINK(ptl_link_sn6244, sn6244_single_adr);
 SN624X_PTL_LINK(ptl_link_sn6245, sn6245_single_adr);
 SN624X_PTL_LINK(ptl_link_sn6247, sn6247_single_adr);
 
+/* Senary SN622x: speaker + DMIC. Headphone mux is external. */
+static const struct snd_soc_acpi_endpoint sn622x_endpoints[] = {
+	{
+		.num = 0,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+	{
+		.num = 1,
+		.aggregated = 0,
+		.group_position = 0,
+		.group_id = 0,
+	},
+};
+
+/* SN6220, part_id 0x184c, link 3 */
+static const struct snd_soc_acpi_adr_device sn622x_l3_184c_adr[] = {
+	{
+		.adr = 0x0003300496184c01ull,
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),
+		.endpoints = sn622x_endpoints,
+		.name_prefix = "sn622x",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr link_sn622x_l3_184c[] = {
+	{
+		.mask = BIT(3),
+		.num_adr = ARRAY_SIZE(sn622x_l3_184c_adr),
+		.adr_d = sn622x_l3_184c_adr,
+	},
+	{}
+};
+
+/* SN6220, part_id 0x6220 (SN624x-style), link 3 */
+static const struct snd_soc_acpi_adr_device sn622x_l3_6220_adr[] = {
+	{
+		.adr = 0x0003300496622001ull,
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),
+		.endpoints = sn622x_endpoints,
+		.name_prefix = "sn622x",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr link_sn622x_l3_6220[] = {
+	{
+		.mask = BIT(3),
+		.num_adr = ARRAY_SIZE(sn622x_l3_6220_adr),
+		.adr_d = sn622x_l3_6220_adr,
+	},
+	{}
+};
+
+/* SN6224, part_id 0x1850, link 2 */
+static const struct snd_soc_acpi_adr_device sn622x_l2_1850_adr[] = {
+	{
+		.adr = 0x0002300496185001ull,
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),
+		.endpoints = sn622x_endpoints,
+		.name_prefix = "sn622x",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr link_sn622x_l2_1850[] = {
+	{
+		.mask = BIT(2),
+		.num_adr = ARRAY_SIZE(sn622x_l2_1850_adr),
+		.adr_d = sn622x_l2_1850_adr,
+	},
+	{}
+};
+
+/* SN6224, part_id 0x6224, link 3 */
+static const struct snd_soc_acpi_adr_device sn622x_l3_6224_adr[] = {
+	{
+		.adr = 0x0003300496622401ull,
+		.num_endpoints = ARRAY_SIZE(sn622x_endpoints),
+		.endpoints = sn622x_endpoints,
+		.name_prefix = "sn622x",
+	},
+};
+
+static const struct snd_soc_acpi_link_adr link_sn622x_l3_6224[] = {
+	{
+		.mask = BIT(3),
+		.num_adr = ARRAY_SIZE(sn622x_l3_6224_adr),
+		.adr_d = sn622x_l3_6224_adr,
+	},
+	{}
+};
+
 struct snd_soc_acpi_mach snd_soc_acpi_intel_ptl_sdw_machines[] = {
 /* Order Priority: mockup > most links > most bit link-mask > alphabetical */
 	{
@@ -597,6 +689,34 @@ struct snd_soc_acpi_mach snd_soc_acpi_intel_ptl_sdw_machines[] = {
 		.sof_tplg_filename = "sof-ptl-rt712-l3-rt1320-l3.tplg",
 	},
 
+	{
+		.link_mask = BIT(2),
+		.links = link_sn622x_l2_1850,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-ptl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(3),
+		.links = link_sn622x_l3_184c,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-ptl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(3),
+		.links = link_sn622x_l3_6220,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-ptl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
+	{
+		.link_mask = BIT(3),
+		.links = link_sn622x_l3_6224,
+		.drv_name = "sof_sdw",
+		.sof_tplg_filename = "sof-ptl-dummy.tplg",
+		.get_function_tplg_files = sof_sdw_get_tplg_files,
+	},
 	{
 		.link_mask = BIT(3),
 		.links = ptl_link_sn6242,
-- 
2.43.0

