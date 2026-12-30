Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1FA606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=knWPcpJU;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hfKhE7HK
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 552BA6021A;
	Wed, 30 Dec 2026 17:38:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 552BA6021A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648736;
	bh=wM+dDGi+8PipcXnkxNjgJTlmwU0q+PORdNGcyCsrARk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=knWPcpJUrNDHdNjSSALnVbP9cj/VYvZBh3PnQlKGXztiDm+K/8iEun6sVAMYuXwyu
	 ngfwwoVwAnb2eFhHma9KJwZ9QkdZZ27IuLHzKZy9P2KVN4ybcNzpY2MlSV5FRGSmyK
	 lu6U+NIvQ42YhouPmfTiyf3VRTXa9RTkbsfhqzkg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D67A0F897D2; Wed, 30 Dec 2026 17:32:47 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B9712F8067C;
	Wed, 30 Dec 2026 17:32:47 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 533D8F80571; Wed, 30 Dec 2026 08:52:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798617176;
	b=jvHeNn3cL8bTzOec4AjMvFnKs/o56DzpiqLk44cIVSXTmd8yQWIhYnX8q6oTAPIMa3mj
	 H++FCCgv+kRwEeF/+bQKb7LnNBL3qqYj45gc1a+5dwCoRwvKM587JRquL42d9ES9O6MVC
	 nPpysiEFrsiY2ifef8RtDaGkxmKSAt94XDcNxzANUagC0Fu6pBI4GoCOsJZJc5ucPCfGF
	 /uJtFBG6wNCJKlFP8et/ZeZI1iYSnt58boY44RhrzLY5l36633YbgQIJK3WroeWFl2uQV
	 ckwQuQhY8k15hXcGCk0e/tDMZdYk5RQCDlQIfAfD03dozCYb79yuH9MC3ELqMpQ3bhg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798617176;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=wM+dDGi+8PipcXnkxNjgJTlmwU0q+PORdNGcyCsrARk=;
	b=MXRoiuTMYHdpfFE+T5SwIZ/xng15C8xOsnW6x7qCLZZcuqnP0lqxo6bvemumQXiE2MAS
	 A2ovUQoMuuISFiZzoo3pUj4zYn9VIy7sdNCZ+yEBX6id3jE4cjQvfRFpUUjQIwzRI3ms8
	 QIkE4iZERfR2h5kXIKYLZpCizr3f+YieRrbhubJoVEihlhSUF0y/hQimV0XWcd4dAZF/N
	 ky0jjXQyowt1KKwHM62vIFMK4Y3XsxCjsmytcL/9ib7q89beu3Sk8CYg9IRvXp0mWVoky
	 V1GbYba/Hwop4vxb1zoe6TiZZus5xuiJW2PUZiZvsFFtt1tCGzRfCyELh0ugZvrBvKw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=hfKhE7HK;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 89A00F80095
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 08:52:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 89A00F80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=hfKhE7HK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=wM+dDGi+8PipcXnkxNjgJTlmwU0q+PORdNGcyCsrARk=;
	b=hfKhE7HKTsajqRdgvA9EG9OzxRdWJuNk4n0CGkYiJEeuAmFFsP2fwfZ2xFCor8
	Yv/kxnWaax9ymSt4I6miObleDH/mw40uzD2YEjUwPSomDgOKZoROSwM8XHsG89Ah
	C3DLoK1J1yhVmujcMTGd3vtb15D1qUk6iHyFV+vkLzkJ0=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wCHZhJPuDRrTm1WSQ--.17080S2;
	Wed, 30 Dec 2026 15:52:48 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: "Rhodes, David" <drhodes@opensource.cirrus.com>
Cc: vkoul@kernel.org, Ricardo Rivera-Matos <rriveram@opensource.cirrus.com>,
 yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH v2 1/4] ASoC: cs35l45: fix boot remap, SYNC and hibernate handling
Date: Wed, 30 Dec 2026 15:52:47 +0800
Message-ID: <179861716722.8572.11349460217121676981@163.com>
In-Reply-To: <bc7ea74a-1a0f-4d49-b21f-bbc18ac3ba61@opensource.cirrus.com>
References: <river-v2-03-audio-cover-20261228@163.com>
 <20261228161417.2804-1-riverzhou2000@163.com>
 <bc7ea74a-1a0f-4d49-b21f-bbc18ac3ba61@opensource.cirrus.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wCHZhJPuDRrTm1WSQ--.17080S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urWDKw18WrWrXrW3Jr1rtFb_yoW8uF4rpF
	WrtFW7KF4kWF1S9a47tF4jk34rZ3s5Kay5JF95CryDXwn8KF17Kryayr40vay7Gr93Xa1I
	qay0ywn7Ja4avrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2fO7UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xAqLms0uFAG-wAA3x
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: W73JSNLYBJDCVUYX3QIAWWVHWVYB7ZD2
X-Message-ID-Hash: W73JSNLYBJDCVUYX3QIAWWVHWVYB7ZD2
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:02 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/W73JSNLYBJDCVUYX3QIAWWVHWVYB7ZD2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi David,

Thanks for the review and for looking at the series.

On the firmware download / boot sequence:
The failure I'm fixing is on the Lenovo Y700 (SM8250) with two CS35L45
amplifiers. With the current upstream sequence, the protection DSP starts
from ROM instead of the loaded firmware. The first playback after boot fails
with "Failed to set mailbox cmd 2 (status 1)" and
"ASoC PRE_PMU: SPK1 DSP1 Preloader event failed: -42" (same on SPK2). The
vendor driver does a core soft reset followed by CCM_CORE_CONTROL with
PM_REMAP set before starting the core; the patch flushes the queued download
work and follows that sequence.

I understand this is a generic boot path change. I'll split it into its own
patch with the before/after logs and a full commit message. I have only
tested it on Y700, so I would appreciate your guidance: do you prefer this
sequence to be gated by a DT property for now, or do you think it is safe
to apply unconditionally? I don't want to regress other boards.

On SYNC:
Yes. I'll drop the "SYNC Enable Switch" control from the patch and update
the Y700 HAL to use the existing "SYNC Switch" from cs35l45_sync_controls.
The HAL change will stay out of the kernel series.

On cirrus,firmware-uid:
Understood. I'll drop it from my series and defer to Ricardo's patch. I'll
rebase the Y700 DTS on that patch and won't include Y700-specific comments.

On hibernate:
The behavior I'm fixing: after the protection firmware is loaded, runtime
autosuspend hibernates the DSP; on runtime resume the mailbox rejects
RESUME (cmd 2, status 1), and the first playback after boot is silent. The
current patch adds cirrus,allow-hibernate and disables hibernate by default,
which would change the default for all boards - that is not my intention.
I'll split the boot sequence and hibernate changes into separate patches.
For hibernate I'll preserve the existing behavior by default and only
disable it on Y700 via an opt-out property (e.g. cirrus,no-hibernate).
Would that approach be acceptable?

I'll resend as a split v3 series with commit messages and checkpatch results.

Thanks,
River

