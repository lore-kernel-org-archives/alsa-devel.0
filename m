Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1241606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=eG4EMf7N;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UEIfeW6z
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2BAB660281;
	Wed, 30 Dec 2026 17:43:27 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2BAB660281
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798649012;
	bh=dbGAMpbqab4AcMBfMN8A+MW4h/aRgAHY5hOwDYg2eYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=eG4EMf7NxZsE7kd7jUQjbPmobfrFfCsSW5QybKA1n22mbwQEfT/jphkD7CXPFRiqL
	 ju5EqimHC9Sg82Xx2AOi/flEiyqc7BohGvmXRrGfWLJKP3bx0B252q9U9KDtMYL/Bw
	 /71EOMFyzsDZcjCKocxCNYRpjuikhrHhj5Fx1oQ4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C6847F899AD; Wed, 30 Dec 2026 17:33:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8AC2FF899AF;
	Wed, 30 Dec 2026 17:33:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1465CF80524; Wed, 30 Dec 2026 10:14:04 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798622043;
	b=pnZeXNCHkAZ4zuQMqUebM0oEANTzoblDFwQqCc+esjKashotgOCX3h+Z909RxzZiZaoV
	 DcPQcVI/i27SoFloU2amAsDrr/hh3ILewtVVXFrTdbO8fSkpzxKEAFQzOK7MqansoMzMM
	 OyK7rY57gBcIP++rrdOksDvIpLT041cDH3wLD9Ib66uuAwjI79hdoTuTbQvvcmZZrk5lL
	 MjTDlUL2Y6bywS+79zKTLdMvLim0UJ59Mz5kJgMPHSC3wvZHJ+hv85SO8bMDIrQOUM3cG
	 XpxFp6lP0858gHCOvAxojQgRBSFluBDBodM/zAh6gB5+DRWcNpRcsdqYPN8Rz39Zi5g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798622043;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dbGAMpbqab4AcMBfMN8A+MW4h/aRgAHY5hOwDYg2eYE=;
	b=eIKZCgvGwQ+3co80eENudFl2nBXBdEgGQN8okRg2zDb1hIxl2pA6H/93p1l/j+MVIfd5
	 hHSwMbkPhiaNVg2FtEcEVMcH+dn9hxOQX69R5kwTdV9vlcc66+5lgqnZE4mBxrNTcsZqb
	 +C0hfwrIY+3gQh/YXlF9RGY7nv8u9pzKrjBolI219q+/qSblTDzFzB5mFgjdFTd4R7iND
	 Un8ZQkB52rkk0eWoEd4HGj0iK1YaY//qP0tZCdqgNWdIDzJZiQxG1K09YJQpfh1Ohk8U7
	 hkm6dDBPKrs6h1us0hS/o/iXq0gGYMVP0oiNzDxH0RgzwLJxQPdxcJb27vlVE1KU4lA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=UEIfeW6z;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DDCF4F80510
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 10:14:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DDCF4F80510
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=UEIfeW6z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=SipP9AK1z3ne6PKnCoYT5a05BXB6CN1c9WNr1ds0iag=;
	b=UEIfeW6zuVKPq5+kHcHwT2dqemwcvpZ/PtxlDNuDzv8OSIi6WUrKS5y9fxyS0L
	nZfOhDjGMxFj1OxkPhcZ/14oTgruTP4x20+N858B6J360kd64JHt6PRHGDY6UMlQ
	HDA7Jds2004NbVhHOn83ZcdcsJCuJCpjnZzbUiCBJDg1U=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id
 _____wDnt79VyzRrDysqSQ--.11589S2;
	Wed, 30 Dec 2026 17:13:58 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: broonie@kernel.org, gregkh@linuxfoundation.org
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
 pierre-louis.bossart@linux.dev, srini@kernel.org, david.rhodes@cirrus.com,
 rf@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Date: Wed, 30 Dec 2026 17:13:57 +0800
Message-ID: <179862203732.18732.9212662964634363694@163.com>
In-Reply-To: <c2402c69-b31b-4c07-ba7c-af0bc60f1956@sirena.org.uk>
References: <river-03-audio-cover-20261228@163.com>
 <2026122843-sandbox-preaching-c14b@gregkh>
 <c2402c69-b31b-4c07-ba7c-af0bc60f1956@sirena.org.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnt79VyzRrDysqSQ--.11589S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF1rJw13uFyxXr4UGF15urg_yoW3Awb_ur
	Z5Gr17JrW8trsxGwnxGFnFvr1Sq3y8Gr15ArZrCFWIyr18JF15Za95J3WDZF1xJ39YyFnI
	qas5Jay093s09jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8O_-DUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xbv82s0y1aZpgAA3c
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: WDZRKWOV63AXV7N2K5PBOTHKOK26DALB
X-Message-ID-Hash: WDZRKWOV63AXV7N2K5PBOTHKOK26DALB
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:21 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WDZRKWOV63AXV7N2K5PBOTHKOK26DALB/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Greg, Mark,

You are right: the v1 [PATCH 0/4] series was sent without a clean
checkpatch/applicability check, and Mark's point that it did not apply
against current code was correct. That was my mistake. I withdrew that
series and reworked the audio changes into separate current-linux-next
series:

- qcom-only q6asm 96 kHz capture: [PATCH v7 0/1], cover Message-ID
  <179862194654.9920.5140754385607753267@163.com>
- cs35l45 boot sequence: [PATCH v4 0/1], cover Message-ID
  <179862188331.18100.14129856246413087224@163.com>

Both apply cleanly to current linux-next and pass checkpatch --strict
with 0 errors/0 warnings/0 checks. The SYNC, firmware-uid and hibernate
parts were dropped or deferred.

Sorry for the noise, and thanks for the review.

River

