Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C2D606A68A
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=FDFN9dFl;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HMkXCPUL
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 461866032D;
	Fri,  4 Dec 2026 20:40:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 461866032D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796413249;
	bh=CYV5X+dXQfTJuS9zPzK/2k5MwWljf32ZlrcjuBqgRrw=;
	h=Subject:From:To:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=FDFN9dFl7D9anofQEa6kIoeQz91GywYmewZXllJlYclX8QG6cK9D/xcaHUERQwTre
	 E15Rm4Udn8rdp39wNAPNLDDhx/Lk11HzEIu6DsKWEw9gJ+DbIhubEo1OJebdYjbk1U
	 AkIERlhPgLPBRM/32xPVL4MqaPt9LvT3PuPN6EiI=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 67367F805B3; Fri,  4 Dec 2026 20:40:14 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AB999F80600;
	Fri,  4 Dec 2026 20:40:13 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7F193F80552; Thu,  3 Dec 2026 10:05:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796288738;
	b=pOoL39xz5511aCmnshd24b+gKypFKTqvdjZ62nfgoUbKpopY4dWEKSKK0uN2XCMJozWW
	 eD+T37fwTCfll0v/IW0dCp74cyYqaB9zVH4IARL8BLRJN8p4sWWYaxOthCyMO+NBkHAF1
	 YY/E7yz05xwSb++8eJaykuoIt0DzkPZOyLJdbl25oqtItSjLS8APC2C+CMLcabYwbfdVK
	 WNK3ghP6XCAsGQYZkMJ/pJ/9AJmrLIXbIZMwKiRv/PTyV0P5Tlk+V2aX+JZucfE1wSspZ
	 IuNRX3va5JreBkMeOLTE0QoTt3p04N77MVGTZ6px/eKimj/EwAgDe2BzE+pKsi6Ff7w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796288738;
	h=DKIM-Signature:Message-ID:Subject:From:To:Date:MIME-Version;
	bh=CYV5X+dXQfTJuS9zPzK/2k5MwWljf32ZlrcjuBqgRrw=;
	b=YQDo/Jr5DbPBPyLtGGiaUKrtMHiRTNpSdwbDK7zidtkZczz1apMXEFg/+UACjjq6dnby
	 HgSMMNIRccquyFseZrC6DKgoSi8JSVITmDlCg9luN2zt0aB0DqtLaZ8x1WMzLy+LVI3tv
	 u38H8Hvi4dVRe3Ekza39y5FBrLkZIWBhCBY1ArNpJKqu8doQBH2BEzlUfU5P57keT/YMC
	 zN47IPBijvVtqskJUuCMWcaC9fpauOKydH7bqUi8ObKYT1tgqAjGRkdrZ51Cz6P9YXpf4
	 nmpMLGxki6WDt/27bVSdVMLcUHV18nTvZalt6Ssv4E9V/DNBvQMwMLRJhVd4/cRaTew==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=HMkXCPUL;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 8F167F8012A
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 10:05:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 8F167F8012A
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=HMkXCPUL
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits)
 server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jg7y35KYkz8vS8;
	Thu, 03 Dec 2026 10:05:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812;
	t=1796288731;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=CYV5X+dXQfTJuS9zPzK/2k5MwWljf32ZlrcjuBqgRrw=;
	b=HMkXCPULvBNX1uHdISICwHyrwgEdmLFsj4/6jVJ40d2oQis2iNxOEoQnz38HhBnNmtE9a5
	sENbAKVD3+R+yrn3YnOjbuE8N5BXgQ5C3Sn8ykdk410GDeRa1IAo7icgM/R00VnvmQYUrL
	9l/zJxbqbPEOE3SKLiEuyHSkXnMg4ZXnYuG9+ErKgcNYloiLPpUcgyIf7LtaxB42EH/nxc
	M4XlIjFirScd9AZEAL6ZFy3SIlHPfUhCuTGqpcSpZJagOYAAbtNHABLXyHfe8gHLeZYvQd
	uiX5s7RoWg2xETDcDTFWv+uUQGf9IzOek4uBdEA9rtFNXkxK1/FSJpnPUXXPhA==
Message-ID: <b066c56a422f3a5bd234d36c2776b84247f9c635.camel@mailbox.org>
Subject: Recommendations for my first C-Patch
From: Manuel Ebner <manuelebner@mailbox.org>
To: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
	linux-kernel-mentees@lists.linux.dev, "<linux-newbie@vger.kernel.org>"
	 <kernelnewbies@kernelnewbies.org>
Date: Thu, 03 Dec 2026 10:05:28 +0100
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 689ae15e2c2d1273b82
X-MBO-RS-META: 368zsoon1g5wmw1e37utsip4ajemc7q5
X-MailFrom: manuelebner@mailbox.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: ZCTLCIAS35SUD64SZZJTJNMMXTWJYZE4
X-Message-ID-Hash: ZCTLCIAS35SUD64SZZJTJNMMXTWJYZE4
X-Mailman-Approved-At: Fri, 04 Dec 2026 19:40:05 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/ZCTLCIAS35SUD64SZZJTJNMMXTWJYZE4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Hi,

I have gotten a couple patches applied. Mostly in Doc/ and in comments.
I think it's time for me to step up to functional changes. I would prefer
something in the sound subsystem. Any recommendations? Issues to fix or
documentation to read.

Thanks
 Manuel
