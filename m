Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72B2606A31A
	for <alsa-devel@archiver.kernel.org>; Wed, 23 Dec 2026 21:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=AcWBgMIQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OllxSyqs
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7CB3A601FE;
	Wed, 23 Dec 2026 22:13:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7CB3A601FE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798060443;
	bh=TSAqJNabRNIC89JTNK6hQfpO2mX3iU9rTE0zo8gyCZw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=AcWBgMIQy8S/20G9zGkYtRkn9m9flKpLhwTQlsW5tyf2aH6An61J3+ul3wAtQwn3Q
	 i4QyEsueTbqyhGh5dccbdLFasXkhCINDoCugvDXl5OBGkN3gJgiDnGjZKJiSIbVxBP
	 StowiYaHD7pL998MSLKUlly1cDqe0WlgPolE9j58=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2A970F80604; Wed, 23 Dec 2026 22:13:29 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BE020F80603;
	Wed, 23 Dec 2026 22:13:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CEAA9F80246; Wed, 23 Dec 2026 22:13:24 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798060404;
	b=NU15IF77wFjjilhThSj/TdmAWDImR8sO4psR0+Q7qerMWPX+eFeUdLRnNEYsMkFVz6JY
	 FbyNFNmxKU+Xxqipuskw1r6DNTNR/dRyteI2k8JJPLKs7NKt+cZd1JUSJUZl6NAS3YDF/
	 0a1cq+pa2CGFWuLFC4Irgo67aNQvfKPlWTtP/KM9yeQRCjIjwBgkVrmDbpv6/DTv4IMQF
	 Eqva1vJosAamIX8bDUvV91e/40vO8+KOHJ1GzWl6HcDxlfvjj638tOFH7T1YtWZZkLGWc
	 DSK6mTSTRMHxvLMDIL/TMIDXV1VckDU25T+tknvMRxy9BOu4BPD6/EY2FCCATpIWaUw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798060404;
	h=DKIM-Signature:MIME-Version:Subject:From:To:Date:Message-Id;
	bh=TSAqJNabRNIC89JTNK6hQfpO2mX3iU9rTE0zo8gyCZw=;
	b=h3agQbFSwiJSgYO4FYqAQXwSDokkT6/LzoTm8OCGyG0If/C4i9D0++LBI9DAWohg55Rv
	 nphCLpB0T5JNPM/RgOgALZiJU3HGxQxiyTMrriSVheCBk4qUrsfQetMzbJn3DS5vIfccO
	 WGEtyhshL2HQSMQHgjCXrIvXNnK/Ib0d2RwRvQH+0In0WUjqht+sMBEPw3idagp882bd2
	 H0muKz3oAfJi5qqs1jN/iOhBZE4W6HT25YJm8KvDF2kNuJ54xt5TVBjOt0WyhnkdE8UqG
	 1OToV/JQ1uNbnSHTGyJsID2ZGRF1xgFnAZvG0ILTE1NSF2e9lLivC3nQnG9h/yQcm9g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=OllxSyqs;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1CEE0F8014E
	for <alsa-devel@alsa-project.org>; Wed, 23 Dec 2026 22:13:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1CEE0F8014E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=OllxSyqs
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF73C611EA;
	Wed, 23 Dec 2026 21:13:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DF5C1F000D9;
	Wed, 23 Dec 2026 21:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798060400;
	bh=GmTAGMre7/ieLLwffy5SA7drVPw+GC/w3mo/MmR5sUs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OllxSyqsdZ6VI8V5i7naNj10WOw6AhJXKBElUzZwYLxVA80+izrvF3u5UKorFsP98
	 OFbiyLqCWhocKf1IhhndxXOhQOUozfc4yoWRAuu3TmtYKLEEMv9RY0jKqAWJgVdfOI
	 V98Ne89lvSf1xUbD7cm5+Eu4ynbLvfs2itP3+uHiqXSf+TJTZjSTiQB6LHWIyIQWu2
	 fI4VSIg6IrrwvFZ7jVP2lmp1+fRPWCg5TYYpP4R95wVSRIKO59NCqqQgmJ6hvynRbm
	 1pkEl8Jo1Q0sbY6ElMvkFSol55U7Tj/wpo60JHlm9lr3NL5A3QhTmF8XW82QXwupNG
	 d/UVu335fZGxQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 1140E3BB674A;
	Wed, 23 Dec 2026 21:13:18 +0000 (GMT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] ASoC: rt721-sdca: Add a control to disable
 impedance sensing
From: Mark Brown <broonie@kernel.org>
To: jack.yu@realtek.com
Cc: broonie@kernel.org, lgirdwood@gmail.com, alsa-devel@alsa-project.org,
 lars@metafoo.de, flove@realtek.com, oder_chiou@realtek.com,
 shumingf@realtek.com, derek.fang@realtek.com
In-Reply-To: <20261221054107.1319836-1-jack.yu@realtek.com>
References: <20261221054107.1319836-1-jack.yu@realtek.com>
Date: Wed, 23 Dec 2026 21:13:17 +0000
Message-Id: <179806039725.962067.12044550769137347930.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=999; i=broonie@kernel.org;
 h=from:subject:message-id; bh=TSAqJNabRNIC89JTNK6hQfpO2mX3iU9rTE0zo8gyCZw=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1LHNXnlJbcvVycGCKhazaisAM/g6+bEW5hfY3ly61C
 Kw58aalo5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPpWMPwV2DxFWuvH4pinc/n
 GFpxr+Q4sCnotr20xVfLfR+vllStfsbwPy/gVLKx2bZCG+vEP7f71Wa2hfz5PWNppxWnsdhNmy3
 GnAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
Message-ID-Hash: 6HVAI7TDRY24IAZ22UCYC4ENRSVHBGZO
X-Message-ID-Hash: 6HVAI7TDRY24IAZ22UCYC4ENRSVHBGZO
X-MailFrom: broonie@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/6HVAI7TDRY24IAZ22UCYC4ENRSVHBGZO/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

> HP impedance sensing of RT721_S (BIT(10) of RT721_HP_AMP_2CH_CAL1) is
> enabled by the jack initial settings. Add an "Impedance Sensing Disable
> Switch" control so that it can be turned off for factory tests. The
> default value 0 leaves the hardware untouched.

> @@ -2075,10 +2117,17 @@ int rt721_sdca_io_init(struct device *dev, struct sdw_slave *slave)
>  
>  	rt721_sdca_dmic_preset(rt721);
>  	rt721_sdca_amp_preset(rt721);
> -	if (rt721->wf_id == RT721_S)
> +	if (rt721->wf_id == RT721_S) {
>  		rt721_sdca_jack_preset(rt721);
> -	else
> +
> +		if (rt721->imp_off)
> +			rt_sdca_index_update_bits(rt721->mbq_regmap,
> +						  RT721_CAP_PORT_CTRL,
> +						  RT721_HP_AMP_2CH_CAL1,
> +						  BIT(10), 0);

If we only do off then if the CODEC reattaches without loosing it's
state and the user turned the control on while it was detached we won't
update the register.  If the device detaches the preset will take care
of it.

-- 
Mark Brown <broonie@kernel.org>
