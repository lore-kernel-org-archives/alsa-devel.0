Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A27606A6A8
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=D+lihZZP;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=A6iQcvxy
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6C5B16022E;
	Wed, 30 Dec 2026 17:33:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6C5B16022E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648421;
	bh=EZoYu91lVGeHToOjb9wQsw7Drq0y05Z3nngxeihAo+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=D+lihZZP6G974mG0SclIKYGegQp2DP0oL1gFOBrVSlRyaBe8EHHWlJ8XjmoVGbZId
	 i0NuA8Vy9vZwq71qtJ145pb6QIztjNHPYOOm/b6Mqpdi5nLq2v6zidEx47aO4877jJ
	 QOXM6lWSLLsMNHs3mfR7Ahufi2i+IfzDdbrnpqR4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C4BBFF806F8; Wed, 30 Dec 2026 17:31:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 68EC8F806EF;
	Wed, 30 Dec 2026 17:31:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4B495F8051F; Mon, 28 Dec 2026 07:29:54 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439393;
	b=k3No9EB7pFMxjg/Vr95MT66H/yfF2XPb6TfcqHiVcJRUYuQZMS9yTa6R/fhsuVAN5q8a
	 FQHyBzI/vjw/S7u1CVARh7XUtpQa2lFUYnGdaYCcBCyD1js5OxUc+So084AG8afwsrnRD
	 +JHLJ72h3i0lXYmC7ES0oEeZLy7+noMHbadq9W+Eo1J5serVrGKzTyu6ZY8r404xItTbC
	 VrnIzA1DaqOJisQ9cZQDpHiQgjmRbiJ0+fvuYmi5litFdEIDOFX2NmafJeBHcJvnQ990/
	 OgbwhAGeeFMxFHySTKHuuErwAD5rghMPZTGC7TPy2FqojbMy0fCamWWbaCjGpRpYmvw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439393;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=EZoYu91lVGeHToOjb9wQsw7Drq0y05Z3nngxeihAo+M=;
	b=a+SfBQT+0MtptUM1o2hbt4T3U4w5JsLKi8Jf+0K1jcHVBSPcEqGwxJKBMNpH8s4HBpzf
	 1ufVmm6gNA1H6w7jMNC42qmQxuNdjlmMVFx1PYJRra+EedamG15ik4HwZBcOFX4ciH6HJ
	 L1OZ3HbgeskDb13MDsGYIF+8bFQv6EnW1046/VL9zA+umJhlrgCLdE1eVOAdPbLoRdpSC
	 fxeIdBxs6J9hfI7nDRLdx9oc8wGD0ctRjKJj0ccxWoBufAt1rvw2XItbUtBLtN4QOmSP6
	 lHBfqDcWC6/vcJ0N8hQhIPmTSNOuFBOYsscbD1r3Q8hokSvy3T+H5dnZdP8DcSaCrcg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=A6iQcvxy;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id EC723F80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:29:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz EC723F80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=A6iQcvxy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uv
	pP4msrJ2JV+u/cvbEXanVATpP8VU8WOw9UMXqQ5fs=; b=A6iQcvxy5VZq6TYxIQ
	dEbmwvL0wowrH9X1eMJy9w9zAtPRdVlTJ5FmXKzkCGrY9F6BFnJFiUpnwWautJbQ
	yFDgnkzc7IG6Zc828PB+bU9eAzvNz0dQq07opHlqnw+DypavwGwrXg0av/HaDib5
	UIATAPHb1XP+whsBrpPNLC064=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wDnp3_bATJrdiDzSA--.60748S2;
	Mon, 28 Dec 2026 14:29:48 +0800 (CST)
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
Subject: [PATCH 3/17] ASoC: qcom: q6adm: mark endpoint_id_2 unused in device
 open
Date: Mon, 28 Dec 2026 14:29:44 +0800
Message-ID: <20261228062944.1800-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnp3_bATJrdiDzSA--.60748S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KFy5Cr13WF4rZw1kGF18uFg_yoW8ZF1rp3
	98GrWqgryUXFy5CF18Kwn8CFy0kw4qyFW3JFyqv3y2kF15JrySvFy2qr4SvrWUGFWkGayF
	qrZFqayYqry5K37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jpxRhUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bze4msyAdwhTQAA3k
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: 6ZLYR3N5WSQPD4JAYJA2BFPFMNAPPJ7E
X-Message-ID-Hash: 6ZLYR3N5WSQPD4JAYJA2BFPFMNAPPJ7E
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:34 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6ZLYR3N5WSQPD4JAYJA2BFPFMNAPPJ7E/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jiekai He <i@seaslug.moe>

ADM_CMD_DEVICE_OPEN_V5 describes up to two AFE endpoints. A legacy
device session uses only endpoint_id_1; the second endpoint is unused
and has to be marked as such. The ADM interface defines a dedicated
value for this, ADM_CMD_COPP_OPEN_END_POINT_ID_2_IGNORE (0xFFFF),
documented as "endpoint_id_2 is to be ignored" [1]. Zero is not a valid
endpoint id.

q6adm_device_open() allocates the request with kzalloc() and never
assigns endpoint_id_2, so the field is sent as 0. The DSP tolerates it
for some configurations, but rejects the device open for high-rate
codec-DMA COPPs with "DSP returned error[1]" / "DSP returned error[2]",
leaving 96 kHz and 192 kHz playback failing after the AFE port itself
has been configured successfully.

Set endpoint_id_2 to this value.

[1] https://github.com/LineageOS/android_kernel_samsung_sm8250/blob/lineage-24.0/techpack/audio/include/dsp/apr_audio-v2.h

Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/qdsp6/q6adm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6adm.c b/sound/soc/qcom/qdsp6/q6adm.c
index db0ae71f2..7b1dd689d 100644
--- a/sound/soc/qcom/qdsp6/q6adm.c
+++ b/sound/soc/qcom/qdsp6/q6adm.c
@@ -29,6 +29,7 @@
 #define TIMEOUT_MS 1000
 #define RESET_COPP_ID 99
 #define INVALID_COPP_ID 0xFF
+#define ADM_CMD_COPP_OPEN_END_POINT_ID_2_IGNORE	0xFFFF
 /* Definition for a legacy device session. */
 #define ADM_LEGACY_DEVICE_SESSION	0
 #define ADM_MATRIX_ID_AUDIO_RX		0
@@ -349,6 +350,7 @@ static int q6adm_device_open(struct q6adm *adm, struct q6copp *copp,
 	open->flags = ADM_LEGACY_DEVICE_SESSION;
 	open->mode_of_operation = path;
 	open->endpoint_id_1 = afe_port;
+	open->endpoint_id_2 = ADM_CMD_COPP_OPEN_END_POINT_ID_2_IGNORE;
 	open->topology_id = topology;
 	open->dev_num_channel = channel_mode & 0x00FF;
 	open->bit_width = bit_width;
-- 
2.43.0

