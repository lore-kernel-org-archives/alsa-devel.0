Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E895606A321
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=YrgYwzRW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/Faf9CB
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C47F760264;
	Mon,  7 Dec 2026 14:00:21 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C47F760264
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796648431;
	bh=UviesDl2KgR6qySU8Hfxr5I/AQ8oudZfcygFqUedSvs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=YrgYwzRWPsh3qK39K5uFvV+Zfu7d40o1x9IpfhT8WZrWE11g5bkyuRenDJnP95LQb
	 oJqYbOS163HwXCRyTr3UiEPjc7SDcR/X0F13yjDa2SyzC6sR6W9EdT8hL7aJ3GiR3F
	 uD+23g51/pzvuYl7ySJCpWWsTkNh203+NkywlRPw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C5DD2F805FA; Mon,  7 Dec 2026 14:00:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A95FAF8060C;
	Mon,  7 Dec 2026 14:00:04 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1B722F805A8; Mon,  7 Dec 2026 13:59:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796648385;
	b=nq6FfpVnvpSN98wlxob4FWZPZbmv7rZvDs8gG476VEqip8hQ9ohLvt7TZsKhRwRAzwAu
	 cfCStFCkUU8Mlr1Z+vEguPeg1yTTUAa4x4jxdNxYr+mlBo89rfjNt0wRwLUITMnSE6sYu
	 xsPEdFT3v5Sr3X6M2U9lHTLd2kcJgeNBWazzzvlGAXg6qKHJQnU4LLYNMavY98W3ZyD4s
	 f6b0nbVpi0HgVi/4XjMEcsJmaEerekIZuQ2Uw+GOVHny0VwaQtRNU1eNQL5Gb8zb0cJUu
	 No8HurEl/fhdV7/Y94rjPVvESl/Dcb3vitGmyeaXjlkFUgKQ1ngD1OV5Gzij70oMi1A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796648385;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UviesDl2KgR6qySU8Hfxr5I/AQ8oudZfcygFqUedSvs=;
	b=IFAx3A6YpawhhZ0mQDXsZNEqnFs+X6T6iv2nvMmEJvrLB8CyFHyRo0PP2hfR3LIgm5hQ
	 xWHBunke8nztBdaAD67A/1ZQEKVkojWClfgCH5ek6/28HqlRd4IpKyLRL0HaP6e1qpOxR
	 M/dfi5HspG5s8xBY3+x8/VrvQbtdA1oMQedr7bIOp1lsbL/MzfC0roxVwmOUByWwXGt37
	 TM89skQmchlfgvh6zhE/pxPH12sjqn8BmnzX4Llbqo07Ghlm7ZrXTySRNZakYqC8+phBK
	 dIjyxylpFB+E/dd7wudoHi3KA8Am++XTD0pBfu7w9nUCFkXZFkBnxL0pU+seMZUw0XQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b="h/Faf9CB";
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id ADAB9F805E2;
	Mon,  7 Dec 2026 13:59:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz ADAB9F805E2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=h/Faf9CB
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7099A6205D;
	Mon,  7 Dec 2026 12:59:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A093A1F00936;
	Mon,  7 Dec 2026 12:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648380;
	bh=KMFHwpZQDfaEFOu6NeD78l/blGUI6M5rPlFmTTQEP8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h/Faf9CBcvSGYZXxDxmCN/YZnNOrO/LzD6POI5XEjeLQPPn74XQLzlbIfEC1Pl2yn
	 L2TsIXiUtbvu7XB6aDHP2k94hjVdKgUB80ShbDZY58JHdHRFOdufHLJPnnqKGjVHNG
	 TqoNxfk8VFRCG+Tq6rTWW+J8LMtNUAmBVjofGsj+VapH2zlYqRwU3evrBufhbIRoH+
	 K8GatU7KtshL+mROkhJG4AHCfBj1XESqqXMbtz6rJXnXdDJHYEiewqKMhDjrzTpCSf
	 STbK2Icdb1oBnh88MvoQSsIg8eEJA+yi5WTT2A31VqZ/PuOThQGDW0CuyA7ihblbgB
	 RZH3j200Y8jRQ==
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
Subject: [PATCH 9/9] ALSA: cs46xx: Validate capture hw_params before binding
 hw_buf
Date: Mon,  7 Dec 2026 12:57:39 +0000
Message-ID: <20261207125829.3434236-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207125829.3434236-1-lee@kernel.org>
References: <20261207125829.3434236-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID-Hash: YV6VCIO577OWNXUMWHAY3MLIOQIAIBZJ
X-Message-ID-Hash: YV6VCIO577OWNXUMWHAY3MLIOQIAIBZJ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YV6VCIO577OWNXUMWHAY3MLIOQIAIBZJ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

snd_pcm_hw_params() invokes the driver's hw_params callback before
updating runtime->periods.  snd_cs46xx_capture_hw_params() tests the
stale runtime->periods instead of params_periods(hw_params), allowing a
reconfiguration from 2 periods to a larger buffer to remain bound to the
PAGE_SIZE hardware buffer and read out of bounds.

In addition, snd_cs46xx_capture_open() does not constrain
SNDRV_PCM_HW_PARAM_PERIODS to an integer, so a fractional period count
in (2, 3) still reports params_periods(hw_params) == CS46XX_FRAGS while
requesting a buffer larger than chip->capt.hw_buf.bytes.

Verify that params_periods(hw_params) == CS46XX_FRAGS, that the buffer
size equals CS46XX_FRAGS whole periods, and that it fits within
chip->capt.hw_buf.bytes before binding chip->capt.hw_buf.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-b7b15499-bf4f-4fd2-888f-56e326b8dbd2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/pci/cs46xx/cs46xx_lib.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/sound/pci/cs46xx/cs46xx_lib.c b/sound/pci/cs46xx/cs46xx_lib.c
index 7d96a2b15946..8dfd30174bfd 100644
--- a/sound/pci/cs46xx/cs46xx_lib.c
+++ b/sound/pci/cs46xx/cs46xx_lib.c
@@ -1254,7 +1254,10 @@ static int snd_cs46xx_capture_hw_params(struct snd_pcm_substream *substream,
 #ifdef CONFIG_SND_CS46XX_NEW_DSP
 	cs46xx_dsp_pcm_ostream_set_period (chip, params_period_bytes(hw_params));
 #endif
-	if (runtime->periods == CS46XX_FRAGS) {
+	if (params_periods(hw_params) == CS46XX_FRAGS &&
+	    params_buffer_bytes(hw_params) ==
+	    params_period_bytes(hw_params) * CS46XX_FRAGS &&
+	    params_buffer_bytes(hw_params) <= chip->capt.hw_buf.bytes) {
 		if (runtime->dma_area != chip->capt.hw_buf.area)
 			snd_pcm_lib_free_pages(substream);
 		snd_pcm_set_runtime_buffer(substream, &chip->capt.hw_buf);
-- 
2.56.1.915.g69d5ec7298-goog

