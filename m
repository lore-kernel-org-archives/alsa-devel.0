Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0E1606A31D
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 04:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=B2rlDx4n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbG7VcHv
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 38DA76031A;
	Mon,  7 Dec 2026 05:14:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 38DA76031A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796616893;
	bh=Op565gCr3oZ2igjZsEM+N8zB7fdobzdhFSrLhzOXaHw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=B2rlDx4nzzUdAr+xj60y4b7BhEXgmnNfmh+wqxv5nbuCi/ebUhk74FBv7Ljm5f7KB
	 DAK7esskGopISi048HGfaxPvziOb/fwiAS+Zvvf3shtHSkDCeGWQzs1YbRhng3ti7U
	 yC3ZBLH5jImzOVvfopZvfXgNSUOk99dN+fZKfsSo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A3454F8057A; Mon,  7 Dec 2026 05:14:20 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1254AF805A8;
	Mon,  7 Dec 2026 05:14:20 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 419F4F805A8; Mon,  7 Dec 2026 05:14:12 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796616850;
	b=QUXU5glI8W9lI0h5QpmOjk3GBBhe3S0yD5HxBmXDxI4rfIb8glZrzs/raLBHKx3fk5KL
	 zJ3NL5l7rIFkWhsMX1IHFPtWLqwiH/55KzHHW5fxMKaTDIo/4+A3SNmQgWuyv2LjZqbT/
	 zxZnFcV7Gx6gWm7GuoTTML3k9Y5FTEaONFfJwlwR5AuhGdcaSOFv5nsHPByF1KryDSDMU
	 /d3yg35P1URArQ3kh6tARs6y777SYuKBhhDxN95RZb0W/4DwjixiB9IpHwYEIe+4vlXMd
	 3QxrmUKukjmiIsMJy1XtdcLYLKCASIrgC1dQHJFqi6kPSrZngMhBWXoAZNwXOPYs4OQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796616850;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=Op565gCr3oZ2igjZsEM+N8zB7fdobzdhFSrLhzOXaHw=;
	b=OaDmfNztFuDfDQzIjNHPsT8o+lAxIOC9n7iz+PgtITUFkzUUTDy7ntIbW4nSBU+Rmpg8
	 pyaArfj+uFKX58PNjLhgio8PyQAeY1dX35xiOLT9OBeDb+0kRozQ43+BMfxbmigzoP+sJ
	 sdyDvDXIzc+uoK6TRtJFWv9XFng20FBLiqm/45v94x0LUl89X9+r7EDaLvdfT+/+y+MO+
	 IJhhEke4wnhKSlxAMW+kuRrbyP/RrwkICeCqvh7aH48kZqVocU/Ci+YGkdVhJvLOmX1P0
	 VmYc/NGutiGqUw06syLr0aBza3p58izz0CxSBtx1dmFNVX4QhpEVnOGkMQa7KNJctZg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CbG7VcHv;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 5A141F800E4
	for <alsa-devel@alsa-project.org>; Mon,  7 Dec 2026 05:14:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5A141F800E4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=CbG7VcHv
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 645826023B;
	Mon,  7 Dec 2026 04:14:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671301F00936;
	Mon,  7 Dec 2026 04:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616846;
	bh=saoBIN9bP0S7onw3IaWMtIn+sOu/JrdE8EVuUQpah+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CbG7VcHvPY55+zaUdLiT0893sQXe0zW6y67cBkG9hxhHLRZRuBUqqBLZG/LuB6RVT
	 ELGZiEaJB3Q1/eumitP3VIqXw2h045EsIq5lZZu34oPhAUb9taSfOEEDcnfJfS1Cdp
	 xzlJankJqKZyvpCJMA8Zht70NqJv68ZTibPsLRSfqbY49H1F8W809e0hbkrd1VjeHp
	 EwLUaZbB091HcaFIZqApt9jWwg1XKA3acsEN7wOOfIP4E7eg50Z+0MrSc/h/6faY0r
	 /vfDbOuoeMd1CtZvfjpuRarrawhzY1s7Gfsn05UHAd68b5a2AuhpdcvtRyCiWn8IJY
	 QspjpgLgejhUw==
Date: Mon, 7 Dec 2026 05:14:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH v5 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one
 sound DAI cell
Message-ID: <20261207-humongous-devout-caracara-aca7bd@quoll>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
Message-ID-Hash: OFC6PM3LC5X4DLECVFFUJ3MALCM7CUPN
X-Message-ID-Hash: OFC6PM3LC5X4DLECVFFUJ3MALCM7CUPN
X-MailFrom: krzk@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/OFC6PM3LC5X4DLECVFFUJ3MALCM7CUPN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Fri, Dec 04, 2026 at 11:30:41AM +0000, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> The codec now has a VI sense capture DAI next to the playback DAI, so
> boards which wire up speaker protection need to address them separately.
> Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
> boards which only use playback.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

