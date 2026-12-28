Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA40D606A6A2
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=B2vdVSrj;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=T4DJfKWG
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 238366022A;
	Wed, 30 Dec 2026 17:35:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 238366022A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648540;
	bh=dPX+7EDUbdCfq3RY+yuRsW52KD7NaeVrTx99wvGY830=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=B2vdVSrjSZC15vcte2BVZo+4LPGYQ3eaMnmqAnsgXPQhttBe1bZsSwXrKr+1Ur6ok
	 Or5ZJLktfaIhaABm75znsfxTzQw4shQnFlQf0k4QdN9YMIrgajQGt6CZmJwX4QUjQq
	 I/kHYhVLp9tajhjsfYSgv/dHjyYlJdis1Iu9+4zA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3AF29F80C7B; Wed, 30 Dec 2026 17:32:13 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id DF6C0F80608;
	Wed, 30 Dec 2026 17:32:12 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 65197F80538; Mon, 28 Dec 2026 13:44:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798461889;
	b=bYCY5MHb4Zebc+x49WZmRkMk1RRTTQxfrqYH55T2ymwgtRP6+a3HoPjOe10o0aeOlL4j
	 NPMgrZ9lTJRrEEuI5g/EcRIQs2E/4bR6cS6/OH+HIQT3QWz0ZBot9i80LESWB9tt+l2M9
	 Wf9lNJFQ6EWYDx5trkRxblzYXti3J7gJ6eCKAU6jHKpti7D6DtItcPnAynVd1NXag7aLH
	 E1Gps5FKNwz8hZXjg2IGe83haS66JTs5tcA+/ZCL3NaoUdqs38D4ZLA904qN9fTuYreVx
	 NeZ588IqSZKaXza/ww5UCTOzIfSZbCh8A8TDE5EzlypiunrrqQPUo96ggNHn66+eCDg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798461889;
	h=DKIM-Signature:From:To:Subject:Message-Id:MIME-Version:Date;
	bh=dPX+7EDUbdCfq3RY+yuRsW52KD7NaeVrTx99wvGY830=;
	b=O/DnZPhshT4mMzJTdzQ1jWA6oHuFh34RyVrdNakjNn8mD5bX+wZ077aP4JqsDSDHhbjg
	 vrv5R8ZlVR9gwAcroWetnMG44oh1deVRTgfJoiQa2bUXsfRVO6LKvC9WPU6935TsDXM+F
	 TQ3PpSAzZMqaud2kNnvF8394zN20+ujS4YCpXmFS3+RRs77EAByGxqemVBCPjPk4aihMx
	 +YUezyZ3LfRuCKyqOm4dh2eolC4Oyv+nD+OfVrLK45vhW1nXE72GrQnsA1WZ22oXv75sN
	 d8lvTVoiuiJnT91pL6O0uMXGjHN7PtVY2FYXaGtRaq+Pib+pcNl5xTd8oy1Z7gEECqA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=T4DJfKWG;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id BD6E4F80169
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 13:44:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BD6E4F80169
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=T4DJfKWG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Message-Id:Content-Type:
	MIME-Version:Date; bh=dPX+7EDUbdCfq3RY+yuRsW52KD7NaeVrTx99wvGY83
	0=; b=T4DJfKWG1CX9pLS1SOPu9/Z8K06vNqVMSbw2Vvs+dl7yRKYN+03hZ5NV8o
	vz6wPAlqw4OgYAWpuVkJnJwrs7Gk2FJ/ck4VsG6rqPCqgYgaZUZJANuVvC96Nxdy
	vqYQLoGG8kYSjUyXdXJ7ywiDsynpnU+CViLSG7Ys3MZ81PpLk=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wD3n9S4WTJrKkxPTA--.17645S2;
	Mon, 28 Dec 2026 20:44:40 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: alsa-devel@alsa-project.org, linux-arm-msm@vger.kernel.org
Cc: Val Packett <val@packett.cool>, Jiekai He <i@seaslug.moe>,
 ShioUmiusi <i@seaslug.moe>
Subject: Re: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
Message-Id: <retract-audio-lists-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3n9S4WTJrKkxPTA--.17645S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUohFxDUUUU
Date: Mon, 28 Dec 2026 20:44:41 +0800 (CST)
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bjr72syWbi7pAAA3X
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: YFHPAENHXA4TLVCR2MNV6JGDBMPVDZA2
X-Message-ID-Hash: YFHPAENHXA4TLVCR2MNV6JGDBMPVDZA2
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:46 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YFHPAENHXA4TLVCR2MNV6JGDBMPVDZA2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hello,

Please disregard the series that I sent earlier today under this subject.
It included patches authored by other developers which I forwarded without th=
eir explicit consent. I withdraw the entire series and ask that none of its p=
atches be applied. I will resubmit only my own patches separately.

I apologize for the noise.

River Zhou

