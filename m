Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2476606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=uo6ACCft;
	dkim=pass (1024-bit key) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=Tb/nMx7e
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9996E607EB;
	Wed,  2 Dec 2026 12:05:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9996E607EB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796209534;
	bh=xr6dkY1KtioKOEaRiLdIyNPXrxtpGHMqAtofj4H3AcY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=uo6ACCftSxf6oQlwlOqmCg/wNDpx4qOTig22EKNs8DHYVowooYh0y8o3EjLYJmy8c
	 X58SJazEHU+ZtKUQWy7OiHrLn9ldt1oPu9tBGONoLkINAasxGwXN4MXZGg02Ux4c+8
	 GdDw6IFrnWHNzGBURCl2JwPN4FMKnUfYKf81QdTM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 67F10F89FD6; Wed,  2 Dec 2026 11:42:19 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 165BBF89FCD;
	Wed,  2 Dec 2026 11:42:19 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 00964F80579; Wed,  2 Dec 2026 03:22:27 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=160.236.52.249
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796178144;
	b=Air36KuaHMX67iX9aagW9tkKO4Xj4MFLpiWXbGo/4yf4RQfOy9MSDUUFSyP+QirYdxCV
	 HFBVQ5Q5uEKYi2IXNQFrYevrWkRg8fSEgqLBFneXOOyFNXr7fEExfanvgnUY1riAkKlWC
	 DyPqMszL9+Pk7f8cmQbnx4mizolS1SzmaaF2N+Q46NxfTdPVR5nsOh6yNwYygRefN0WGK
	 ttH0cUhmSohmEI4XKCRIQ42iLaS1jrmZSci/KQ1sCsMTW+gA/w9N6X03eSKcc6KWtEQUM
	 SEQ0h6MwYJeNt6er7+uIWnJLRHnmJr0/dROiBc0p3Uejz9syIU+eNC3+p9ubqTdb5eg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796178144;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=xr6dkY1KtioKOEaRiLdIyNPXrxtpGHMqAtofj4H3AcY=;
	b=hnnzyR9WMB8Xr/GmqdIw3Ol+bXTLzp2TJ07nz+Lnon0iM4TK51+BglsqEXVkgtg/FLAN
	 MhcSYQrcMXN9wl7KfKbjkjBDT6yyG7QveRums05k+tPamYTiDLBW61eCkpahF5hBG2TmV
	 D6aje6a+20tTTU6siBg/B8wMPHK/gR90JoCxCixChkl+fXpLBGT05CM7ZWwJlcUvPdTN0
	 myyXOXWCHdLwd8INrHCZyP5YjmluVZOr5cWEYm4bRKE+LebcC5rDvLAeA299t45WcSErv
	 p4kjIffpU+JwBS37KMXA6jToTbwfm8HG46Kpz1vZhefdzM4GJDU2r28mv8b0nziPZQw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b="Tb/nMx7e";
	arc=none smtp.remote-ip=160.236.52.249
Received: from mail-m16023652249.xmail.ntesmail.com
 (mail-m16023652249.xmail.ntesmail.com [160.236.52.249])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D4C99F804F3
	for <alsa-devel@alsa-project.org>; Wed,  2 Dec 2026 03:22:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D4C99F804F3
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=Tb/nMx7e
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56c097dc8;
	Wed, 2 Dec 2026 10:22:15 +0800 (GMT+08:00)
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
Subject: [PATCH v3 3/3] ASoC: Intel: soc-acpi: add SN622x PTL/NVL SoundWire
 machines
Date: Wed,  2 Dec 2026 10:22:09 +0800
Message-ID: <20261202022209.77448-4-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202022209.77448-1-qianghua.wang@senarytech.com>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2348f492d09d8kunmf567d604db0484
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHk8fVk1JTkhOGR9JQkhDQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Tb/nMx7e4VBUNXZMmCK5VkxtSFEzlMrNgS4Au+aE53bWB78rZbGUZMqsBapcpz0ygXwKcHepiCNg1sE7lVlxLyYUl2OpVnYYyr/PC+vikXBfRWJ9FNT9eJS6eJdeOZmm4ZBePxKlxJGcuJBXBfsmOVIuSrnzcgC9x+ehw29NyUg=;
 c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=H671KVvAc5PpFw3Ic2KC3IWx29fZeiZzccbYoutV0UA=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: GLSM2CX23F2WNNGT7AE6TZZHLG7642LN
X-Message-ID-Hash: GLSM2CX23F2WNNGT7AE6TZZHLG7642LN
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:37:25 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GLSM2CX23F2WNNGT7AE6TZZHLG7642LN/>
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
 sound/soc/intel/boards/Kconfig                |   1 +
 .../intel/common/soc-acpi-intel-nvl-match.c   |  79 ++++++++++++
 .../intel/common/soc-acpi-intel-ptl-match.c   | 120 ++++++++++++++++++
 3 files changed, 200 insertions(+)

diff --git a/sound/soc/intel/boards/Kconfig b/sound/soc/intel/boards/Kconfig
index 553ad123d..db344f7f1 100644
--- a/sound/soc/intel/boards/Kconfig
+++ b/sound/soc/intel/boards/Kconfig
@@ -550,6 +550,7 @@ config SND_SOC_INTEL_SOUNDWIRE_SOF_MACH
 	imply SND_SOC_TAC5XX2_SDW
 	select SND_SOC_DMIC
 	select SND_SOC_INTEL_HDA_DSP_COMMON
+	select SND_SOC_SN622X_SDCA_SDW
 	select SND_SOC_SN624X_SDCA_SDW
 	imply SND_SOC_SDW_MOCKUP
 	help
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

