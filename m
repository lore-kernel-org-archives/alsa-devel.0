Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FEB7606A322
	for <alsa-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=GENOh1mn;
	dkim=pass (2048-bit key) header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256 header.s=dkim header.b=JBVyI0GA
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2FE8D60224;
	Wed, 16 Dec 2026 18:03:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2FE8D60224
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797440599;
	bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R4sLWJanptUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=GENOh1mnQ7hcu+AQm8krKtD36KQYWQcK8o7nh3Di41FGNiJa8vfYl+rhyqVZmqhBW
	 /FkGKpNGBdL2B/riQ4XFwhqJ+gahBDfBLFUi37FhgpooPXYRlM7f9+u9MsVRYUKHkn
	 MHAySZUuObDGHZVGEQ2R3PvdLg49Fz+BD+Zqnk3I=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 05051F8083F; Wed, 16 Dec 2026 18:01:43 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C3BA3F806B0;
	Wed, 16 Dec 2026 18:01:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2E5F5F80537; Fri, 11 Dec 2026 14:49:19 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=144.172.75.126
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796996955;
	b=MXhUyiKSyepQ7cnlvGJwPEvVMU2Oh3RxfWCknDctEykCCAOzbGRu4JNpmBjQPMN38pPJ
	 ZhkWhQ6Z73udNziTvlWWXPPvBVty2vj6qFYKy0l750tY+ALdPgN8TS+PXWze+1P1F+E/T
	 39rFSNdqz3CWQ7gJIrfVp4PADVNMWo9eBGjBzwjLefDv4I5seFsKAGARHL6XSgk0YHIqi
	 9BcFrWDQcGLJk+JgQ8jryAG9vbRbXpMLLsPOIgSQZn5usq4W/ha9WFNVmZ2pQkcPogF7h
	 C0ZQ1qdxSfO6BKtV7FPOub7NwmFAcyaUPxAp7RV5KWOcMg6T33D+SQgg+dYkbcwbpDg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796996955;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R4sLWJanptUA=;
	b=BEIEnV0huTjnKki+82edgJEvBW3jaKQ9D/rSoU90pUSDouSo/VbO/6P3hkzC94sBp70a
	 PNah+ZC2dQADY7X0NqkF9SdXe2gJEGQwsZW6zdFrj9AF20SVdR2iuLQcqN9sgQqAw8gc4
	 1Ms3Nirx5iZOMc/5sb6xOmmsFBPcVJpotNEYkkf6YAb4Oj046uz2AqyobQwXnSmV+rYIl
	 sRog+an0KtvLCeEbhtd4m10as9Pm4bIP0AuZ0GJnEfZErjwxdgFIWNe7QcrfE47EscOPU
	 k35PBTKpzQvowHFl5ia23kW1pkhpmcJ4pQoPc/fSjJAR9c1Mlxpbq8q9A9PKyB6LBnA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256
 header.s=dkim header.b=JBVyI0GA;
	arc=none smtp.remote-ip=144.172.75.126
Received: from mail.wgnode.com (mail.wgnode.com [144.172.75.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id DF001F800D0
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 14:49:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DF001F800D0
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256
 header.s=dkim header.b=JBVyI0GA
Received: from mx.wgnode.com (mx.wgnode.com [127.0.0.1])
	by mail.wgnode.com (Postfix) with ESMTP id 4jm9sg1p7Hz3Nt4
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 13:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mantly.vip; h=
	content-transfer-encoding:content-type:mime-version:references
	:in-reply-to:x-mailer:message-id:date:subject:to:from; s=dkim;
	 t=1796996950; x=1799588951; bh=yXRteCI+ouR/Y4NjKNZVn6C+ZzvHrp6R
	4sLWJanptUA=; b=JBVyI0GA06D3AAAPiKqJI4tP1a0tTWADObiWX3HO36VlecJX
	UbjxjscWoO78XwcL4n1rdCO1Jft5LqvekoQhqKUnPRv1yy/SgamjREG5wPcuUcMM
	jCPaDW8TFBxhfzoGu6hmMTnvnny2uHwPrluQnsEu4UVFeiNtZF2SQNOdCfwHBpfJ
	PqjdsSfnoOeRccrVmXgu9+DKbyUypGNpvbu+Cp+dwyBjy/vMXZSrtW4WxXuNQDbd
	eMJ6H0cKcT2FbhihOBQfomdvfUVwLVz+QIhwZw9stAkNTWUVEdMfQm01b9Vs0+u7
	iKUjSHQ7WPAW+FWOQcB3rFX1Tj9rnjW1zY60tA==
X-Virus-Scanned: Debian amavis at mail.wgnode.com
Received: from mail.wgnode.com ([127.0.0.1])
 by mx.wgnode.com (mx.wgnode.com [127.0.0.1]) (amavis, port 10026) with ESMTP
 id 1kYBNeaUqlNX for <alsa-devel@alsa-project.org>;
 Fri, 11 Dec 2026 13:49:10 +0000 (UTC)
Received: from william-x2-elite.localdomain
 (pool-151-202-48-158.nycmny.fios.verizon.net [151.202.48.158])
	by mail.wgnode.com (Postfix) with ESMTPSA id 4jm9sd4PyTz3Nt1;
	Fri, 11 Dec 2026 13:49:09 +0000 (UTC)
From: William Mantly <william@mantly.vip>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 08:49:08 -0500
Message-ID: <20261211134908.63867-1-william@mantly.vip>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261210181618.29458-1-william@mantly.vip>
 <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MailFrom: william@mantly.vip
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: M4ZRPI3OQM2IU2UTFW2EMLGCKSIG3RYV
X-Message-ID-Hash: M4ZRPI3OQM2IU2UTFW2EMLGCKSIG3RYV
X-Mailman-Approved-At: Wed, 16 Dec 2026 17:01:10 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/M4ZRPI3OQM2IU2UTFW2EMLGCKSIG3RYV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/11/26 11:21 AM, Srinivas Kandagatla wrote:
> Exactly, I will be spinning a new v6 series hopefully today or early
> next week I can test full end-to-end on A16 including the full tplg
> changes and share it the details.

Thanks Srini, that's great. I'll watch for v6 and test it on the
UX3607OA as soon as it lands, including calibration, and report back
on the thread.

William
