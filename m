Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FA4606A323
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=a3azXiw/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rb0veMu6
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 14D11601DC;
	Thu, 17 Dec 2026 15:16:02 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 14D11601DC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797516972;
	bh=4c/WAfRW4s7HRVBRbc1G/j4NqkWlIZilwwQ+6tR9lEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=a3azXiw/Zy5R4X3Yz9bHE+w+Ut0LQQLWhyuz+Bhm0pujcReZDa3PaZoYCXh6Df6Vt
	 nIWXbi8ka8buEtMUxIRe9Wmid4urTx6BtRc/zPr1p9Bk25NUxGLlISF+xK6Qj9YZwR
	 LR2mh8hsIJlZUfEYc8eQap4fK7JojBzJjppjP6Yo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C93C6F800E4; Thu, 17 Dec 2026 15:15:36 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 49320F80612;
	Thu, 17 Dec 2026 15:15:36 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7F9EBF805A8; Thu, 17 Dec 2026 15:15:31 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797516930;
	b=Xyap4wN4Hn0h2gxrbsuXt6+dZmNPMYi8PGGIYPGtDQ0c0miPyJ1orbRCTPaz49o/3Hp9
	 mKT4MsacXLH2/2hVY5VkGP5f4L70T1B40BI8O7eUHYVxgR9nZwwcu2hA8ynGeUFbi0vQu
	 4XOWfmevA6a2emPsgdHm40OQ1yX7xzrMiu+kahBlci+Q2SU3s+lMxd/w7t6L3lQCxZTAH
	 eYlgxUR5xVNBKdlEBnD+rnVfHo+fPgb+yMFuvdZ7caATS2/Nz92IgktwY8M5bmhzQ29vj
	 zPgohuCMc8J5lsu2A2qr5Y2lvi0np+4RcJtClSI0OKdw59GOvMsyY7fjxYNEH+7WRow==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797516930;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=4c/WAfRW4s7HRVBRbc1G/j4NqkWlIZilwwQ+6tR9lEk=;
	b=oxKgp6hyiFPnvUUVVU1zIZb9Ef8b/WuyWdIsCrzXUBJQBdaZJTa4kNyCs0ghiKCVsLaj
	 jofUheoPnHmsTM64p/Yi0H5ZcX6+yv/3zWe5ja9hXpS5e/p/nBGJ+P4s+33m2woR9A4xN
	 SWGfAXuIZeaR24LCZpFXiLYuJPOPWHuvF3zSAvF4ZNfUxZuj9VcT7hPHOwbiXqFron7fB
	 KdygdtrDcUZRyitD35dZM/stoww2ZmC9HkttV4UHSVYJZX95lZQmPKO+/ce54VmZO3zIL
	 pTObjXpNEo3glDe0nEqELJEA6YRsjAQbD7Tk+RInZtzogh6P6kh3oRhu3exjCizYS2A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Rb0veMu6;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id A12BAF800B5
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 15:15:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A12BAF800B5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Rb0veMu6
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B09D62050;
	Thu, 17 Dec 2026 14:15:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CA31F01564;
	Thu, 17 Dec 2026 14:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516926;
	bh=d/uzZ6PRPoHMbZMfaXBc6zJroUVr0xMGVTPFOTVSw0w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rb0veMu6Dagqf8wEKNaGOjb7sjNwwuArLakPKOJaACYaz3H42elhBWwZzMtTyZIDS
	 qcYQ6Zfn4SAHC6eBA26uulMRxVAtrn9bDcU5rk2AxuaOMof49KNbQTIUUT7c4lnpvd
	 mHOjtqovuRMCDByrUCzqujOR51dJj+nIwJdB2IfmyOQhx+RJnFIk8FkbV3khLWJ5DQ
	 qOEo7xUjcB6+LjrOMy8WyGifsLB3zOkWSelkAHRyhAn+sljAL3uxLJ7e64QA1Os9zG
	 v/D/tRUnK3PaHfivQbmunKXCyYweVqHTRgdo0t4MhyocLAFCJhclUr55xBvXVY7B28
	 z+pbv9owtRu9w==
Date: Thu, 17 Dec 2026 08:15:25 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	William <william@mantly.vip>, linux-arm-msm@vger.kernel.org,
	linux-doc@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	alsa-devel@alsa-project.org,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Jonathan Corbet <corbet@lwn.net>,
	Mark Brown <broonie@kernel.org>, Takashi Iwai <tiwai@suse.com>,
	Shuah Khan <skhan@linuxfoundation.org>
Subject: Re: [PATCH v6 06/25] ASoC: dt-bindings: qcom,wsa883x: allow one
 sound DAI cell
Message-ID: <179751692501.3796708.6961898604961400160.robh@kernel.org>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
Message-ID-Hash: NS6MH5TWMJHURZEWKWES5WTU36BN6CDA
X-Message-ID-Hash: NS6MH5TWMJHURZEWKWES5WTU36BN6CDA
X-MailFrom: robh@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NS6MH5TWMJHURZEWKWES5WTU36BN6CDA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


On Wed, 16 Dec 2026 08:03:04 +0000, Srinivas Kandagatla wrote:
> Mirror the wsa8840 binding: boards that wire up the VI sense capture
> DAI must address playback and capture separately, so permit
> #sound-dai-cells = 1.
> 
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

