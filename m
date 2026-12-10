Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8B4606A320
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=qkcYLU4x;
	dkim=pass (2048-bit key, unprotected) header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256 header.s=dkim header.b=sFl9RvcO
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A6381601F8;
	Wed, 16 Dec 2026 18:02:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A6381601F8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440569;
	bh=at5ZTCPTo6Sbm6oKJLZYGXdYSCPwhdTp9yRkDn1vUBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=qkcYLU4xCDnQiOpVooaT75IUdhqWZAUVa/zPt1GEiytfVw8wSbda3acaLB5680t1J
	 iHyOScb/I7t6z8FQbtC0W93DySVcDXMA4bEdvVCWB3jvwz9zcsyFEQCDi+5mwn4sWA
	 TTTG97TPIBzb6BW3N3bZwcbjQbTZ7yTfJf89pBq0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 05B77F8076D; Wed, 16 Dec 2026 18:01:34 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DA44CF80764;
	Wed, 16 Dec 2026 18:01:33 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 687CCF804D6; Thu, 10 Dec 2026 19:16:24 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,T_PDS_OTHER_BAD_TLD,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=144.172.75.126
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796926583;
	b=qbbSCoZWM9fIxv1+N9cpBjN5RxeZBi63soIQkpf7hdoJvoJCgZiuDo3RQk267d/X9lrX
	 nlq3yNdDTJqHbfOYh2VEFD4Ll0gmY8PLTwXqSiFKkBCEDAnniHldwFxnDxYJl6mDA+0DF
	 fbVh9mAkUll/97EcqEixIFVGLdGVMGuWGRKG7S8t2JYWyLB+dAKPL1SDuw9uHeYG/Nkd5
	 Q6JSGnP6NPQGW8xNtIozQ+ngd4Zq4mpMuRFtm+RjfQBqLjNaS5JBAH/HW5ocdM9CLSnmP
	 nrePiDN7GDoxkgzRjfjG7jdsD/y8JinEx85nB6529fJmVgE6bpraxSn6f8Pto6RpF7A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796926583;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=at5ZTCPTo6Sbm6oKJLZYGXdYSCPwhdTp9yRkDn1vUBM=;
	b=qhRG6RMFgNQ1S4vRMcNbLwxQ9BLCX0Ozk3XWn62Bh7WzG6z0PxDft3LRlW5bCi4WiU/u
	 ACOUcZCvkPaxWzaZFHUV4q+Hbh1o8NFliYtrlKx/ySHPCeMdRj9lWJZGdqDzNQcab5qXH
	 3IVhnjkJJnDTeZKgR0pfu5Ufh7vddxF/ZjIXIg1q+JRpMDPHHqb7zssRpHko/HmtD8lx6
	 AYbYdQmrGTKKUH7WpOHZgiMsaAF73BrHJgbDXzszaq1jZ/8zvgbvaI/cGObkXTYnLXa9c
	 nwVM5qEeqcwD6ssFYKCQlQBWb49T3cKN7sEJe95dQJGN4NaZyKVz0TYhvu+lS6+v9Sg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256
 header.s=dkim header.b=sFl9RvcO;
	arc=none smtp.remote-ip=144.172.75.126
Received: from mail.wgnode.com (mail.wgnode.com [144.172.75.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BF048F8025F
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 19:16:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BF048F8025F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256
 header.s=dkim header.b=sFl9RvcO
Received: from mx.wgnode.com (mx.wgnode.com [127.0.0.1])
	by mail.wgnode.com (Postfix) with ESMTP id 4jlgrN0NCNz3Nss
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 18:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mantly.vip; h=
	content-transfer-encoding:content-type:mime-version:references
	:in-reply-to:x-mailer:message-id:date:subject:to:from; s=dkim;
	 t=1796926579; x=1799518580; bh=at5ZTCPTo6Sbm6oKJLZYGXdYSCPwhdTp
	9yRkDn1vUBM=; b=sFl9RvcOj1tRbFKCm1FgHRzp+V/VzqRyg1MbGY7NU1Ttrp6H
	tYU+S5xgt6kLorePl6t79IuMnqlrUQEQnlmBDMZeIu+KLMBHIud/MHs/7+JbNq8d
	MUXChGtCwOQDZLvOsH0mzadF+lkBc1vPu7Ag4P7/lKLKeT1wbjRzfLa8coi95z+x
	q2jpHAsYqv6qNrnoX2OoqZBcJomoRfeEUSe+MxB4RE7rvGjNpSgAwuHhoPPnV8t/
	YtcTYlNsQV6bXA3elvhR9/r2YWWKto59M89tlZjmZp+OSy9TrKkAweVcDH+hGdRg
	ejUnyDXBSKmCGDhKMnHcPZQf+e8uyRuorPtX8w==
X-Virus-Scanned: Debian amavis at mail.wgnode.com
Received: from mail.wgnode.com ([127.0.0.1])
 by mx.wgnode.com (mx.wgnode.com [127.0.0.1]) (amavis, port 10026) with ESMTP
 id yp66Qgp2Y1h0 for <alsa-devel@alsa-project.org>;
 Thu, 10 Dec 2026 18:16:19 +0000 (UTC)
Received: from william-x2-elite.localdomain
 (pool-151-202-48-158.nycmny.fios.verizon.net [151.202.48.158])
	by mail.wgnode.com (Postfix) with ESMTPSA id 4jlgrL4Lvvz2JqV;
	Thu, 10 Dec 2026 18:16:18 +0000 (UTC)
From: William Mantly <william@mantly.vip>
To: srinivas.kandagatla@oss.qualcomm.com
Cc: abelvesa@kernel.org,
	alsa-devel@alsa-project.org,
	andersson@kernel.org,
	broonie@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	kuninori.morimoto.gx@renesas.com,
	lgirdwood@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	pierre-louis.bossart@linux.dev,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org,
	tiwai@suse.com
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
Date: Thu, 10 Dec 2026 13:16:18 -0500
Message-ID: <20261210181618.29458-1-william@mantly.vip>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MailFrom: william@mantly.vip
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: P3S65B5W2YQDIKTILJ27HBZZACIXWN6V
X-Message-ID-Hash: P3S65B5W2YQDIKTILJ27HBZZACIXWN6V
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:01:09 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/P3S65B5W2YQDIKTILJ27HBZZACIXWN6V/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi Srinivas,

A data point from a retail Glymur machine: ASUS Zenbook A16 (UX3607OA),
4x WSA8845 (woofer + tweeter per side), x1e80100 machine driver.

Without SP, the speaker digital volume limit of 81 (-3 dB) in the machine
driver is the loudness ceiling. Even with a host-side port of the Windows
Dolby tuning, the output stays well short of Windows. Raising
platform_max to 87 gets roughly to Windows level, but needs a software
bass limiter to avoid low-frequency over-excursion. That's exactly what
SP should handle properly.

I'm happy to test the series on this machine, including calibration. Is
the glymur branch of your linux / audioreach-topology / alsa-ucm-conf
trees the right base, and does a 4-speaker Glymur retail board need
anything beyond the CRD DT changes?

Notes and configs: https://github.com/wmantly/asus-zenbook-a16

Thanks,
William
