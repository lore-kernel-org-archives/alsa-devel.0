Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E9B606A32C
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=J1mNmTQx;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZIz++3g
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 47CB760322;
	Fri,  4 Dec 2026 14:09:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 47CB760322
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796389750;
	bh=ulbCZsurHH2FzHsG5FN5mehIbZylwTm3KbRr7+3py6w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=J1mNmTQx2CjROHfMjPkfMAcqL0VtkKlIvhVkVKFROk4MdPVrcCYVM45/WTfhSwWv+
	 QOvU08Y8FSpfg1NwAoBLdiyEFUBe2CgKo2XJaQA0OBA9zKAyAbysv7YPrjkt2pXcTG
	 QLsCaEWhEHQB9A9QV0/4FtYHBS1b4AMUWBD68Ih0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A446FF805FA; Fri,  4 Dec 2026 14:08:35 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4E8C6F805F4;
	Fri,  4 Dec 2026 14:08:35 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2C459F80580; Fri,  4 Dec 2026 14:08:29 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796389708;
	b=Ba6iigPUVs9Yu4M8WtKc8IIDmXGK7LF+YjivbQJWLRL2SwLSKqUTkwNCNuyWn93AxjZv
	 garzfHBQmki/ydfbq548WSjl73l//aIfR3c4yScdrpxBfKjNyLM/ac7lNtlKu4PlteR3p
	 EkMa11dTiXiiLwDCBBFmlo3vX30sU5LFk9vjQNjjmeUdqtDjRy/OmyrNHlbxgF8T59oSb
	 R1/jkbiTDiDB0n1kJ1B7wzT0aB7mYiBOqVgQFroUZR+SCqZrhY3Ud0J98XrRB2skfhL2l
	 eGtIpGhUfRUzgfBqARfg+JafhcJpResOWjGrMKfnrAIUjFzvE+gsXR43arwXfRZwwbw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796389708;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=ulbCZsurHH2FzHsG5FN5mehIbZylwTm3KbRr7+3py6w=;
	b=hpNXRvOiiKm7azdYQu7cF4dhLwYT/MLCaCvWN/wu9LUiSUYMnQQ6sejEb0NXX9QVk2yj
	 wyWRHGkJr1O8x/OSg3I2FkukYGCnhjbOKy7cyVAxpJY1pVZloX6LzaH5Kn5GhxZtVQiMN
	 FswPmsLjF/hIMsW2Lvv3PDM/JE7uuFXpOke7qnwyt+DRtd1AWL8zOICAyq/yagOmvu3hw
	 KuPj6wzQQ/Fc9WS7+kzPI2f7v0nlRBlGgLDUpLC7lFQ9ePF7Ot6ZgSnY4NlHflSewijQ2
	 Tmp9ksPz7gYSF8/YaKJIAhtGCxM4iD4ZGwfjwb7jYA0lImYTlYy36wojO/zrUkQ3hTA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iZIz++3g;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 474E8F80020
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 14:08:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 474E8F80020
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iZIz++3g
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E4F16439F3;
	Fri,  4 Dec 2026 13:08:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA2D1F000C2;
	Fri,  4 Dec 2026 13:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389702;
	bh=wVhjxr/W6eDAKVtQPiMDPZXLyG1OoC56Rwx5RCgPbU0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iZIz++3gnMcd5U8W+JPsvkAeCebgmgUEGhih7XKHOWvisM6Y4WOPaXHL3FfzAEkca
	 4/u3v8ej4WkwMTRfOqlcr2OpNBRUI2ggC3pr+MyRUaHqaJyOz0D50rNqnwDZWVrtek
	 XuKBh/opuKkFAQU6ePBTvqQCgeNARbzYpU26dL932gVA3cgVPLfsCzUA44YwKCGPkf
	 BAjMPxavFO2Da2rijQ511iddO5L96159xweDuhH/QZhSTfHQoyIg0COra4XJsRmb5y
	 YgdLpYb2Gi9asOc91GmaVVo0uZCe5UEHEWgiBCWRurRqPAdJRRI8NCUivHIgEWn+yt
	 xg2t2mLUmSHFQ==
Date: Fri, 4 Dec 2026 07:08:20 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Bjorn Andersson <andersson@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Conor Dooley <conor+dt@kernel.org>, alsa-devel@alsa-project.org,
	linux-doc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Mark Brown <broonie@kernel.org>,
	Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
	Takashi Iwai <tiwai@suse.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v4 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one
 sound DAI cell
Message-ID: <179638969652.2352830.16626580790190192462.robh@kernel.org>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
Message-ID-Hash: FC75Y6RPMZLG6DOPAUDDL65A77RM6U26
X-Message-ID-Hash: FC75Y6RPMZLG6DOPAUDDL65A77RM6U26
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/FC75Y6RPMZLG6DOPAUDDL65A77RM6U26/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>


On Tue, 01 Dec 2026 12:47:34 +0000, Srinivas Kandagatla wrote:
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
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

