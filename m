Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE2F606A333
	for <alsa-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=g9O6yuTV;
	dkim=pass (1024-bit key, unprotected) header.d=perex.cz header.i=@perex.cz header.a=rsa-sha256 header.s=default header.b=S8e+vjaV
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 066CC601C4;
	Tue, 22 Dec 2026 21:24:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 066CC601C4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797971069;
	bh=KIVvNqH0upbksDwRNoH/CDzaJQbM4BhOaKXTNh2y5qE=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=g9O6yuTVfq79U9ttYpQmbEEXH2E9DB/TLsUw6C9xOTOsg9bQEuzdqJ8lcREsVrEba
	 cng3Gw48c7yoVrMVIwE+QPqAw6m1+UCJQQwnNIRr6bCLf05Xwmbx3LZgNJXDS6Ud8G
	 dWpA3cqr7Xb5FSnFwsA531UJVUfoILVYKF6/fl/o=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E0DCCF80624; Tue, 22 Dec 2026 21:23:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A5BB8F8060D;
	Tue, 22 Dec 2026 21:23:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 02F7AF804B4; Tue, 22 Dec 2026 21:23:49 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=77.48.224.245
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797971024;
	b=rb1hiPTLhKRAN2FruyjAST5qANLUK9qlYTGdMlRq+FP/cpDm2kGmFZjgzyPRNq4rhG1F
	 5gOHAmpgtCJ896/mrKumq0+pBcHQn1+8XCI9NN03/IomE7yZ23iZ1m8iPcSpSLXct+RfB
	 xiI3NjoArmyGUAzuB6a6fxJ/GNHY4lot1AjE595mie2fWhdvkd1FmsemcZgSmZMbZoxe5
	 7T4MH7GVlekbFGzXbb+/9UbEVXvHhqZ2e0sJxaxsByUEWDh6dzxjODeUlStrcKUVtnYP4
	 Qfz9W01DWR/dTMxxPPhtOHCnpFiiaLIMKYxOL/I0wN4n/PYr2qlKqkjHO1KKW5Hk0nA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797971024;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=KIVvNqH0upbksDwRNoH/CDzaJQbM4BhOaKXTNh2y5qE=;
	b=ExcDxYzwIhGPvAj7n/cCia+JaJlYyq9HT6z6xK3JDyQ8VMi4J1E+i0OLQlSSpKTNTXrn
	 qgzgFAbZGbwrF4ciGF8YF9MUvKhQGt6zocDq7Oc2f22giViyBhk9ww8NTmDMu2iRPdy4B
	 PSX+6DyjJVVldVvoOboNb8o2+vLbn4SpR7TZbIL5E8j4lnNsUyIFYDrJijlcFb4L7b0Eg
	 ur84OpnouiW2c3/1TL7+kiNE28DALazo1ODTmnXTBivh0fT2TJbP00rhzuSZbpvT5lIyl
	 vZZnEZSVzB67n2GQRVFLNnmsPR0VMJoZX+FNVhEhy9eS2QjGAFaHyrGbDrrshoxbx5Q==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=77.48.224.245
Received: from mail1.perex.cz (mail1.perex.cz [77.48.224.245])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D2E17F80424
	for <alsa-devel@alsa-project.org>; Tue, 22 Dec 2026 21:23:43 +0100 (CET)
Received: from mail1.perex.cz (localhost [127.0.0.1])
	by smtp1.perex.cz (Perex's E-mail Delivery System) with ESMTP id 6229E4101C;
	Tue, 22 Dec 2026 21:23:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp1.perex.cz 6229E4101C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=perex.cz; s=default;
	t=1797971022; bh=dnPSQ/g7BiqdBXc0sVy7UFA4GeJYXck7/4JGHS148SM=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=S8e+vjaV5Uod2dU7dgDsTv4nVx8wy8ePyhniDWcuHLFfpsbYN/Vxea/ib2HLUD3TG
	 vNjEp3hx83Nkr36/3rIlCvDUDqTWF4RQ3WciHfcM9I6szVH6mkD2EtkjHQNHXrmeB2
	 KcoYzXEFCI7sh4BxE6kdaH28Dp0loSbffsn7Y/3c=
Received: from [192.168.100.98] (unknown [192.168.100.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	(Authenticated sender: perex)
	by mail1.perex.cz (Perex's E-mail Delivery System) with ESMTPSA;
	Tue, 22 Dec 2026 21:23:40 +0100 (CET)
Message-ID: <e3f7fb05-562d-4a25-b2d8-a30eea6acb4c@perex.cz>
Date: Tue, 22 Dec 2026 21:23:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] alsa-utils 1.2.16: speaker-test sine generator outputs
 inaccurate frequency (3551.91 Hz instead of 3520 Hz)
To: debugging <happy.debugging@gmail.com>, alsa-devel@alsa-project.org
References: <e3b3e3ab765f0055ae4cd09163970ab7912e8574.camel@gmail.com>
From: Jaroslav Kysela <perex@perex.cz>
Content-Language: en-US
Autocrypt: addr=perex@perex.cz; keydata=
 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
In-Reply-To: <e3b3e3ab765f0055ae4cd09163970ab7912e8574.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Message-ID-Hash: YR3M2U2XVVVHDT76KHV2WQIAJ6IXM75P
X-Message-ID-Hash: YR3M2U2XVVVHDT76KHV2WQIAJ6IXM75P
X-MailFrom: perex@perex.cz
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YR3M2U2XVVVHDT76KHV2WQIAJ6IXM75P/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/22/26 15:28, debugging wrote:
> Hello,
> 
> In alsa-utils 1.2.16, speaker-test -t sine outputs an inaccurate
> frequency when captured directly to a raw file via ALSA's file PCM
> plugin (bypassing DAC hardware and audio servers).
> 
> Environment:
> 
>   * Package: alsa-utils 1.2.16
>   * alsa-info.sh output:
> 
> Steps to reproduce:
> 
>     1. Capture a 3520 Hz mono S16_LE sine wave at 48000 Hz to a raw
>        file:speaker-test -D "file:'/tmp/st_3520.raw',raw" -c 1 -r 48000
>        -F S16_LE -t sine -f 3520 -l 1

Hi,

thank you for your report. The issue was fixed in [1].

Jaroslav

[1] 
https://github.com/alsa-project/alsa-utils/commit/1a64d76b43a417984d0979484e0dd072089782e4

-- 
Jaroslav Kysela <perex@perex.cz>
Linux Sound Maintainer; ALSA Project; Red Hat
