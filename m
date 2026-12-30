Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D720D606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=qvWnSFxN;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TfJHMuUy
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B925860297;
	Wed, 30 Dec 2026 17:41:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B925860297
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648867;
	bh=k/BinX9twOjft7jExv0j6vpzbmyUBdGc1bk7x6la6+M=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=qvWnSFxNas4uo7kvK4jZ9hXmtINEb9yIPAc5kBqg+5qpvj1AwZVfvRXcdWSXgBWJ1
	 4GkiNp0kL5eIs74xpRcXsC6cI6fYbeVAWu/OW4atFWe1W1ThMPHRTcdbgHV3v03C7Y
	 D1iyPiKpM5+a7D8X8oluU2yksYACeVV7iwgAAE8M=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3CEDFF898B9; Wed, 30 Dec 2026 17:33:08 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E55B2F898AF;
	Wed, 30 Dec 2026 17:33:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 45C89F80588; Wed, 30 Dec 2026 09:56:13 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798620972;
	b=r23KOwaOMIgG3Kx9KKUturh6ItYPM5x+mk08gsdXEpIu7d9g95RFp4TASlOMwLj91W1h
	 Jw6ovWDhV4gaHlQ1PLS3BkLu5osLOH2rM/wymQ7G3bXxjosrm82HmM6zqxuO1WmmTo1m8
	 iCHPp96rZa37R7vi63+1SG3gc5/54+ZDWwNa9Qx6xVqUL3y2F+ZSfX0iUk7tscoXVwoHK
	 nL/hU5LxBOdXYhu9cTUlgj0BwcqSR9fnqRb7fpl0aONVzhFzlQtRM10sDYlMXN0ucpG+O
	 LoEOFe56VkMiGbNalTx/koVZ0iHJtWtaUoZ6fj7I2nJ/j71W18lAaVLAWjuGeRvJfOA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798620972;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=k/BinX9twOjft7jExv0j6vpzbmyUBdGc1bk7x6la6+M=;
	b=JCNxpiwAtbeTeiEVOH6SyEJRhta1E2O2aQrA2MKWNySzkCcnr46AJ7jLNPrJxn3eiSuQ
	 7qSfjN86tjCjLz9eF4OBbDc5tI3vAbuLiV1Rg1WNYW/LbtizlZmJb1YiMG47O776W3x3f
	 3DZjtFM5JFj8J0QpMMJvBDrDwUUuHIrJPRpRrOcKVbWqpmYVrkJ+grZHc5U9PJ3G4gvC6
	 mr+eprn8/nt0ObIoo4qGVH6av8eHIhQQEZY9HvAXjg3uAzYEvOWDH024h6ywlzMLw2xnf
	 NYY5notZSw/TrSGgDAbGn7JMylUescq/JeEZMzYSa0sCFheh0Avs1Cfbj49R/gSFUDg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=TfJHMuUy;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 9010BF8007E
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:56:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9010BF8007E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=TfJHMuUy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=j0BiZxd3V7jQannYXbCFmdYnO/uhi4E/PNlMTDYOufo=;
	b=TfJHMuUy/U7BqtlSUkkvq7/qBrg/kqb4Qb0Au/0sWVn373e09jrbjhmUSpDfEp
	FqOGiOhMuv+UWHg7rAH6x7D++u9U6MFjTzZYppICwkZF0E3X+woVEs6qLZb7wniw
	iXpi6xYuVldsinwg/1ufigj/KyiUdwOtLMbWgW2omtl3E=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id
 _____wD3nxIkxzRreYCaRQ--.29103S2;
	Wed, 30 Dec 2026 16:56:05 +0800 (CST)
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
Subject: [PATCH v6 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 16:56:05 +0800
Message-ID: <179862096512.3992.3158524164715507640@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3nxIkxzRreYCaRQ--.29103S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw17Cr47Gr1kXrW7Wr47XFb_yoW8Gr1rp3
	yIyF4rA397Ary0krnrCw10qr4rJayxGrWrKFWjv3yIkas8JF18GFyUA3Z293W5Gwn3G3s7
	ta1Duw4a939F93DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3zVbUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wbi5ms0xya6eQAA3U
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: FZTW4BURCY7Q2G62WCFTLUXBFQQ3XOFR
X-Message-ID-Hash: FZTW4BURCY7Q2G62WCFTLUXBFQQ3XOFR
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:16 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FZTW4BURCY7Q2G62WCFTLUXBFQQ3XOFR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is v6 of the qcom-only audio series. v5 used
SNDRV_PCM_RATE_8000_96000, which adds 64 kHz (not supported by Q6ASM
playback/compress) and drops the 12 kHz/24 kHz capture rates. v6 keeps
SNDRV_PCM_RATE_8000_48000 | SNDRV_PCM_RATE_12000 | SNDRV_PCM_RATE_24000 |
SNDRV_PCM_RATE_88200 | SNDRV_PCM_RATE_96000 in both the hardware capture
table and Q6ASM_FEDAI_DRIVER capture, with rate_max 96000.

The v5 commit message also cited an S32_LE capture test, but upstream
capture advertises S16_LE/S24_3LE (S32_LE is playback-only). v6 records
the Y700 96 kHz stereo S16_LE capture test (384044-byte WAV, rc=0).

The 4096-byte capture period cap is a pre-existing limit. It still allows
10 ms periods for 96 kHz stereo S16_LE capture (3840 bytes); 96 kHz stereo
S24_3LE is limited to 5 ms periods. Raising CAPTURE_MAX_PERIOD_SIZE would
change buffer sizing for all rates and is left for a separate change.

The patch applies to current linux-next and passes checkpatch --strict.
The exact upstream mask change is compile-tested in the Y700 7.3.11 tree;
runtime validation of this exact mask is pending a reboot because the
device is in active use.

The v3 2/2 SM8250 playback cap remains withdrawn; it needs a
Y700-specific/CS35L45-level design.

River Zhou (1):
  ASoC: qcom: q6asm: allow 96 kHz capture
---

