Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE993606A336
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=vRUkYSPy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7MxTZMf
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id F1DC96024C;
	Mon,  7 Dec 2026 14:00:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz F1DC96024C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796648418;
	bh=PVcL4TwKoISBhOJIhOgdUxlIOTGkT/rpXTq5t46RsmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=vRUkYSPySJ8okFM41GxjYwEY2n39UtvCBebZ4U6xzYOPtTNekjqhC4WMIuDzGT5xi
	 J1QeUdpVj+ReJk4OCbQrPoK8n0EV2WHRoBsFII7NYKuI3xr4O/yKw8FwK1H2UR9gaU
	 e5cZaFc2FEhNQcMz8Nht+DNjJsuryssfpgv4JCGM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 76972F805F7; Mon,  7 Dec 2026 13:59:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D9E3FF80603;
	Mon,  7 Dec 2026 13:59:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C4D9AF805BD; Mon,  7 Dec 2026 13:59:35 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796648370;
	b=QlxDxlWcNwqFp0LNVWl66BY/xekU2/bqqNrqbrbrq3XC0IsH8hGg/gKSFXltvwcqjDsx
	 6dODp2dHyXDyaXV1m307sHeS4826nQiA1/BuF7U3EplDBhqBnQDN8aL828KLj/uBI/afz
	 0rcxidoHfyJwcglzKmftQYc1FYlD1JDORGcVTRlpamWaum3fplDwJPvMRh4w6TmJZBmw/
	 hP9+owQTe70/iRmByk0xaESCyL+U7+iJhXQ00DQVSDoS7et6h+4dxs5cfxImi+rbF3k/B
	 gtnZ8iXJ5wRqSzt0ao94bNmwpglcPl1AoPPjASmDAjOo3/2367LIy8D7O1xq6GwZPzA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796648370;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PVcL4TwKoISBhOJIhOgdUxlIOTGkT/rpXTq5t46RsmE=;
	b=rMGW/mLHjCsLWkp9M0fpV7fy8HAeWOrtxdB8dn+kEe9ThHIuqJNuo053uWsttXMNCwQD
	 Oz6DWDfNDhr03mkyOMbx+2z0mP8fSDPBvjfQLg7O/VNPEq07oEDqw35945X6mEiyAde66
	 3lZTzcO6vncLwuJivGdo3b1FL22eHP+wNHgBNwFss2/O11QpbAupzUAruwkV4IywD+MNd
	 HEipOnIdyxfev0tKOyrJh+UpIArN+XQE1ZibPobHzwkVe2RLhIXJG5QdsasoAs/92C+bU
	 TvZWL+OQFetJeZ6AxVkHUHHD7qXTUsonVs2YZzUZ0UZ0hqrp1RoD63OV4GOI5zbJozw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=V7MxTZMf;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 6771CF8057A;
	Mon,  7 Dec 2026 13:59:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6771CF8057A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=V7MxTZMf
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0206841657;
	Mon,  7 Dec 2026 12:59:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DCD51F00A10;
	Mon,  7 Dec 2026 12:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648364;
	bh=LxJkLw2Rs/wilv1ZQMlsb3BfTt6HlVzin/EDFHXZeKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V7MxTZMf/PprL/dz92gsbvGoMcqegxuIDMT5XOrMCVbSDRCfzKdXWLid7RKSGukc+
	 aJS1qn9/+QnypOuVdgve2YmlKy1AsyLxvn58SNjaDmVrk+c4iqXmsI81BqpWz9hZhg
	 G3PnFflqeXIB+nQLZjcw3JkWtJN9cyl8LfOMZunFB7UCI4yxXN4HCZ4qXOUXy8cu8S
	 JGr8pe3ztvkZ3ODoJzPKpKkEWPQgbpxgZ0ArR6peVrk0gzPVrE1wON5pjvVDo3SlDe
	 xtkMM4C44pFCdMITnh38JYH+MwilDw9PqrfsYJ3NbWlZcHhZP9grAktJsH/rvBdxoH
	 cb5UsafeaS5/w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Abramo Bagnara <abramo@alsa-project.org>,
	Benny <benny@hostmobility.com>,
	report to <alsa-devel@alsa-project.org>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 7/9] ALSA: cs46xx: Validate bank and range in DSP download
 helpers
Date: Mon,  7 Dec 2026 12:57:37 +0000
Message-ID: <20261207125829.3434236-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: LJA3TKFY3TPSMJ2NDYMKR4SXDFNAMD43
X-Message-ID-Hash: LJA3TKFY3TPSMJ2NDYMKR4SXDFNAMD43
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LJA3TKFY3TPSMJ2NDYMKR4SXDFNAMD43/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

snd_cs46xx_download() and snd_cs46xx_clear_BA1() compute
bank = offset >> 16 from firmware-supplied offsets and index
chip->region.idx[bank + 1] without validating bank against the region
array size or checking offset + len against region->size.  A malformed
firmware blob can trigger an out-of-bounds read of remap_addr and
out-of-bounds MMIO writes.

Validate bank and the target byte range against region->size before
writing to DSP memory.

Fixes: ad233a5f0f33 ("ALSA: cs46xx: Move DSP blob out of kernel tree")
Closes: https://sashiko.dev/#/bug/linux-be643bad-d1b7-4862-9838-92032d6490d2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/pci/cs46xx/cs46xx_lib.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/sound/pci/cs46xx/cs46xx_lib.c b/sound/pci/cs46xx/cs46xx_lib.c
index 8f7e1716f2ea..7d96a2b15946 100644
--- a/sound/pci/cs46xx/cs46xx_lib.c
+++ b/sound/pci/cs46xx/cs46xx_lib.c
@@ -303,16 +303,22 @@ static void snd_cs46xx_ac97_write(struct snd_ac97 *ac97,
 
 int snd_cs46xx_download(struct snd_cs46xx *chip,
 			u32 *src,
-                        unsigned long offset,
-                        unsigned long len)
+			unsigned long offset,
+			unsigned long len)
 {
+	struct snd_cs46xx_region *region;
 	void __iomem *dst;
-	unsigned int bank = offset >> 16;
+	unsigned long bank = offset >> 16;
 	offset = offset & 0xffff;
 
 	if (snd_BUG_ON((offset & 3) || (len & 3)))
 		return -EINVAL;
-	dst = chip->region.idx[bank+1].remap_addr + offset;
+	if (bank >= ARRAY_SIZE(chip->region.idx) - 1)
+		return -EINVAL;
+	region = &chip->region.idx[bank + 1];
+	if (len > region->size || offset > region->size - len)
+		return -EINVAL;
+	dst = region->remap_addr + offset;
 	len /= sizeof(u32);
 
 	/* writel already converts 32-bit value to right endianness */
@@ -462,16 +468,22 @@ static int load_firmware(struct snd_cs46xx *chip,
 }
 
 int snd_cs46xx_clear_BA1(struct snd_cs46xx *chip,
-                         unsigned long offset,
-                         unsigned long len) 
+			 unsigned long offset,
+			 unsigned long len)
 {
+	struct snd_cs46xx_region *region;
 	void __iomem *dst;
-	unsigned int bank = offset >> 16;
+	unsigned long bank = offset >> 16;
 	offset = offset & 0xffff;
 
 	if (snd_BUG_ON((offset & 3) || (len & 3)))
 		return -EINVAL;
-	dst = chip->region.idx[bank+1].remap_addr + offset;
+	if (bank >= ARRAY_SIZE(chip->region.idx) - 1)
+		return -EINVAL;
+	region = &chip->region.idx[bank + 1];
+	if (len > region->size || offset > region->size - len)
+		return -EINVAL;
+	dst = region->remap_addr + offset;
 	len /= sizeof(u32);
 
 	/* writel already converts 32-bit value to right endianness */
-- 
2.56.1.915.g69d5ec7298-goog

