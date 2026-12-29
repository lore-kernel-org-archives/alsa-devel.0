Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C61606A684
	for <alsa-devel@archiver.kernel.org>; Tue, 29 Dec 2026 04:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Xmu15fLU
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E0EB2601FF;
	Tue, 29 Dec 2026 05:24:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E0EB2601FF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798518292;
	bh=4NOwYEO1ckNjvvG78KpXKJOxApm+lW/ZgxfUj5R1/N0=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=Xmu15fLUuRiUayESKa/XhlJVqSyidx0j8sqN5uEHcENy5lj9BQ12VX7DKY8LNNvMM
	 JkPYuGAr2SlUEHZomMNs7+dcFBh31BGApEt+o5XulLgAchXlxgAUr2ISamlfum54bD
	 GeQYXy274Nw0zUb5u//JuFxCrD9VESll51EC8FK8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 36E2BF80604; Tue, 29 Dec 2026 05:24:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E0C57F805FE;
	Tue, 29 Dec 2026 05:24:16 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E83F4F805B5; Tue, 29 Dec 2026 05:24:11 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798518251;
	b=VlgGsb/HAd+HptLBNYeJT0kR/dRBBbHOZoq+E+4zSbsT6t4vDxgoiidB9/mzTE2xAUw1
	 pjLmHEnyTdfeAyssJjJoU6tHGNUdiNzJ+nVUnobhjOMchKwBApDPb5ahvfDze1GuQtnYY
	 mHuaw7uMLAuwbcC4/CPOH4yjzSNOCXPudNVC+uY21X4ogEWi8SRl4RfqpKZDQe8fxBX8S
	 OzfHxtJfbfDRbTKSt+TWUpjd1ANmpyzHscRid5Cdc+UUY1QpAGhhe3ObUeCksXnZ6gcHY
	 ewHCXWNQO2QQzr7vvhfH5nvb4or8U8DAP0dNlm2FlzRY87Jb3plOhV8ZnoyxfC4uDsQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798518251;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=4NOwYEO1ckNjvvG78KpXKJOxApm+lW/ZgxfUj5R1/N0=;
	b=oudkb40S+tYs0H4Igt0Jdj1fv4uhI45owJ5l2O7jdtOb+oavYwAkrt/Kr++LkP9wq19U
	 FkB1tupuDkZxUSI1N4P8whPkGJkxH4PS8oa77P4m2iKhzZKJeGElBhqKrTrNc0EOECoN6
	 McCH0p1yaNOdM1f6MMEktKA9V1lhEGGLKjUxTxQSIWQtggPIm/Mm8y6utjPBk7N6cBo60
	 ZQTbjwkVQp8rz8w/7Ug9ay6gl+twX1/p/iCyhcv1P5s0WvikrpjLzCKaUj4jh2y0T/10A
	 GWWQmdKG+y1DwsdZEWz9Kgpq5mi8QeFkigIvf+Is0o8wV7JmIzmJsyEwGVnpZuaGDtA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 698DEF80095
	for <alsa-devel@alsa-project.org>; Tue, 29 Dec 2026 05:24:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 698DEF80095
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f59ed1bc20d100-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/982@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/982@alsa-project.org>
Subject: Feature/led for ti spk added
Date: Tue, 29 Dec 2026 05:24:11 +0100 (CET)
Message-ID-Hash: WBR4DKOBMSAP3XA36PB53IJEAJED2G52
X-Message-ID-Hash: WBR4DKOBMSAP3XA36PB53IJEAJED2G52
X-MailFrom: github@alsa-project.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WBR4DKOBMSAP3XA36PB53IJEAJED2G52/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #982 was opened from jimxbj-dot:

Fix the mixer link for LED on the TI AMP speaker.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/982
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/982.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
