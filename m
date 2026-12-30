Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17991606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=f2mqlyyP;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EahK+CuB
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 8A92F602D9;
	Wed, 30 Dec 2026 17:40:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 8A92F602D9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648850;
	bh=hBSfZ2ET1ZinF2AdffmfQ6JUQA0Op7gkmfT//RLGhmY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=f2mqlyyPkezQUCv6XJa0ccm8NZncVl1svsFwzJVcX7DhvOqcm3chWG5Ndp60eZ4Ht
	 Y9Fr3nq4d8EeVW+nU8YiqGSS717p4h0EqcH2zozWw8uKTgItKwdm0qtQNW0A5RmpBE
	 IHPi0sPkYIMmexyYDor7Oyh5w/4HAoNanq5TA9hk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E8BC8F8069C; Wed, 30 Dec 2026 17:33:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 65C95F80695;
	Wed, 30 Dec 2026 17:33:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2047DF80571; Wed, 30 Dec 2026 09:40:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798620049;
	b=RSqP77g82bxU2eA6btQrDJ6XkDXDGnqTt5rDw8uT+bi93hXfkCr5Y4MWkvPdD1aKjuvJ
	 ew1HsTrJUPGGYHf21Kl1nYqjmZuEEnOucfG9leEn4fDU10YHCFMemxpz3i42fx0Kp+eHH
	 ja6eTgmuwd/2d5I3CbRixnsst80MXHijc254cqLEYozYxvuhBxD9L8WsI7VoQ5/VrP42Z
	 IuDZbxw0ObK2piEgO10Sgc+NpWH+yh8ijInobOIbM8OY7ChMzgSsY2y9VXcF8uPCfe7sI
	 UHnoSsWkeQxgSN1aTDS5EYxY8EJhYR0Zu0eqnjhgGuQFtE9QiIUmIPYrtdkKb9YPTFQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798620049;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=hBSfZ2ET1ZinF2AdffmfQ6JUQA0Op7gkmfT//RLGhmY=;
	b=C87rOqfjjn3cD04547zC9UpCx26ykz3lihu+M54Tv5FXuvaKzWTCLPqtsvMKC8xZef+7
	 +i63dpjsyPaOusmvdEAGdsDh1+/wSP7QBz69Uenjj8dF4W9oBaFLGkML/bkJwWItWNDrf
	 Hl1zturfnkhlzS3ThkO76EsKf5d+RUIkXHwMooaZNRylDTSp00WBPxxRMrz0DMr2XL10V
	 80wm1+hBCzgxhbU3iPhzRScae5h7enmfEVR5hMj7Q3Mhl4cIAIVpu9n4eWmGaX8pCsDOU
	 cREcBWDuiXDcbB2Bp4RuODxqgozi5Fhg67jL+Q3kiq4QTn7FsudWZ3OlGWuz+ZMYW8A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=EahK+CuB;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8C6DAF80524
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:40:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8C6DAF80524
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=EahK+CuB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=MOjrbH5GiJnrwtLTl6yQeXE7yP8keGDqv9vylhiVEco=;
	b=EahK+CuBIjiPFew0g7PfVUMjtoBLn4fIEi4lpMDOpEBHdSC1g3pkMweGwP3xXy
	aFgDl7RueAD+uc2XF/1lZt1dgU84iWICWR4W+HCn6RrDIih8+zSDVnnocQUawh44
	9o+kywUS7VH/2WEXcxyfTkQbENaK4FVzlSW+zVdQsuvdg=
Received: from NUCI9.lan (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBn9JeIwzRrIyoIOw--.38538S2;
	Wed, 30 Dec 2026 16:40:41 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v5 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:40:40 +0800
Message-ID: <179862004045.11796.8543406607782416682@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: QCgvCgBn9JeIwzRrIyoIOw--.38538S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKryfKrWxJr1rCw1UCF43trb_yoWDXFbEgr
	yDGFyUKayUJrZ8GF1fGr13Za4akFs5Aa4kKrn8WFsaqa4UJrWxJwn2vwn2yFy0y34FyFZ3
	Krn5tF13u3ZavjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0DEf5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wn6-ms0w4kXwQAA3l
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: XGZLV7C6SZMNK7W777KVNBXV3XSZV3EW
X-Message-ID-Hash: XGZLV7C6SZMNK7W777KVNBXV3XSZV3EW
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:15 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XGZLV7C6SZMNK7W777KVNBXV3XSZV3EW/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is v5 of the qcom-only audio series. v4 raised the capture
snd_pcm_hardware rates but left Q6ASM_FEDAI_DRIVER().capture.rate_max at
48000. sashiko-bot pointed out that the DAI rate_max would clamp capture
back to 48 kHz, and that the 8000_192000 hardware mask would be turned
into a 192 kHz ceiling by snd_pcm_hw_limit_rates(). v5 raises the DAI
capture rate_max and uses SNDRV_PCM_RATE_8000_96000 in both the hardware
and DAI tables, keeping the 96 kHz ceiling.

The v3 2/2 SM8250 playback cap remains withdrawn; it needs a
Y700-specific/CS35L45-level design.

This patch applies to current linux-next and passes checkpatch --strict.
The 96 kHz S32_LE capture path was verified on the Y700 with the local
tree (768044-byte WAV). The equivalent mask changes were compile-tested
in the Y700 7.3.11 tree; runtime validation of this exact upstream mask is
pending a reboot because the test device is in active use.

River Zhou (1):
  ASoC: qcom: q6asm: allow 96 kHz capture
---

