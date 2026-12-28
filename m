Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77473606A687
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=f7s8f48K;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=K3FnlZK8
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E09F56023A;
	Wed, 30 Dec 2026 17:33:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E09F56023A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648442;
	bh=x+cfkk602hCOYMOhn6wTE7bw4A0TiTmp0t/Yfk8nnws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=f7s8f48KSPqdr2M/5YyTCQDBThl0EQlvNDb++a07IevPHCl7tfJMfGAAkH5tsXK3g
	 unTCWw9coeK+Btv6pHuj7NK/6xPb2PRO6lHV/H74YFU+qOAEouhI8S4XrIsO7W5LgR
	 UQ8/eU1VTEv9lb7jaGKwvQeWgDsIsFvFYvFdwOB0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 27A3EF8073C; Wed, 30 Dec 2026 17:31:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 9EDE8F80736;
	Wed, 30 Dec 2026 17:31:55 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DF4A6F805C2; Mon, 28 Dec 2026 07:29:55 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439395;
	b=dNWmw8UwITxvaDNMs5Xx9Iyou6L7jzgI75zq/ZaGsQkAn8nRExTDGwa2j5pgvzqFKYXF
	 PwjhCzB4gmlkiaMg3IuL02lKbGpkt+VCqTxGtOZ1MrsvZxjHg9WitoxTI6I5Up/gKxKxH
	 1brk2jROmBTnUGuhBJ62KPOXUPIl2alNXqNLDe5cFt/K3w2pf+lMHMMj/LqDh/M7tz4jM
	 EBKBtyqYVjVAfcX3MU2FMc0R3h7CLdGoA6gHXUIPHg04yRfUlKkQZ37QyYJpqDaCLbw80
	 dw7nCLURanCSD3NhAJsY0uRxXBaGgEWGyY5KEQSZoQHXPVM4KuZjOAGPKqZMsOGEnHA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439395;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=x+cfkk602hCOYMOhn6wTE7bw4A0TiTmp0t/Yfk8nnws=;
	b=DyKegoA/K7VTRZaBY3IYyfZrRcaYW0eD+XMBRHZZ/BaFUwbXLALpxurig2jAF5kMHbnZ
	 Nb6auql1QJ6Eh5BBVqKCJau02HEyAqSy6Ece0OwCOT4E9sGYzPgIJ/GN7WtaT9SWq5kaO
	 mlnAifEqgTz+KPwPPROzcodjpqpnj8XyBMroXR85K1vczXtaE4/HaWs6pq0T/JhNzYxAm
	 58u3ku1cFc2e1n1PHd72hug2EmpKx7jQgTT2+qVN/DAcfLOkg5eLlGRCmoeMPyP3bXrzf
	 L/rwdxWrfUs8HXtOBIQxwJN/XDNwXuM1yGKC/8M319H/C4HZTF0LXpVdd1SbMHuFILA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=K3FnlZK8;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A336DF80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:29:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A336DF80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=K3FnlZK8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=o/
	oqfvZ70l1MHXm9F/3XDAqfclVfPsY8JwwtsXy/axo=; b=K3FnlZK8eJkeJEi4Yl
	+yg93ST5+KOBdjWKfLno7uTcElkv13C9lWfz5DmX23EeIujtFmque6zR/fuO4zvM
	jTKI/2mbjqGRsUolno4GHDzMMDWQ7DJhZWVzcKrtaRlLhjJuUNo9rHxe/7RZC3MU
	tMVtQVhCeS98XBloj9THLYqVc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wD3X8vdATJrSCLzSA--.32873S2;
	Mon, 28 Dec 2026 14:29:50 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/17] ASoC: qcom: q6routing: handle S24_3LE in
 routing_hw_params()
Date: Mon, 28 Dec 2026 14:29:46 +0800
Message-ID: <20261228062946.1814-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3X8vdATJrSCLzSA--.32873S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WryfKF48Cry8GFWfCrWDCFg_yoW8GFy7pw
	s2krsrury3ZFyxAFyUAw1rWryfZ3s7JFyDWr1UZ3ykJ3W5uF95WF9rtF10v3y5tryrK3yx
	Xry7Xw4FkrZ8Ga7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jSFALUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B7e4msyAd4hjQAA3k
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: KBPDEFNQHFJJ7YH4YRED2M4BPUMQGWEW
X-Message-ID-Hash: KBPDEFNQHFJJ7YH4YRED2M4BPUMQGWEW
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/KBPDEFNQHFJJ7YH4YRED2M4BPUMQGWEW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jiekai He <i@seaslug.moe>

routing_hw_params() only handles SNDRV_PCM_FORMAT_S16_LE and
SNDRV_PCM_FORMAT_S24_LE, silently falling through default: for
SNDRV_PCM_FORMAT_S24_3LE.

When a backend inherits S24_3LE from the frontend on a cold boot
(for example 24-bit playback over RX_CODEC_DMA_RX_0 on SM8250 /
Lenovo TB-9707F), session->bits_per_sample stays 0 from kzalloc.
q6routing_stream_open() passes bit_width = 0 to q6adm_open()
(ADM_CMD_DEVICE_OPEN_V5, 0x10326), which the ADSP rejects with
"DSP returned error[1]" and q6asm_dai_prepare fails with -EINVAL.

Handle SNDRV_PCM_FORMAT_S24_3LE alongside SNDRV_PCM_FORMAT_S24_LE
by setting session->bits_per_sample = 24.

Fixes: e3a33673e845 ("ASoC: qdsp6: q6routing: Add q6routing driver")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/qdsp6/q6routing.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index d076c99f1..854cd1aca 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -1157,6 +1157,7 @@ static int routing_hw_params(struct snd_soc_component *component,
 			session->bits_per_sample = 16;
 		break;
 	case SNDRV_PCM_FORMAT_S24_LE:
+	case SNDRV_PCM_FORMAT_S24_3LE:
 			session->bits_per_sample = 24;
 		break;
 	default:
-- 
2.43.0

