Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B74606A659
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=cozIMqUZ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=icbv/2L/
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9CF5360A72;
	Mon, 21 Dec 2026 19:08:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9CF5360A72
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876537;
	bh=Yl8FKz/CI0y2TnrHG1Vmq+WNmkK0pLmPpYwni9RzSoY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=cozIMqUZEkz+i6/pF2Ru9lekc3MRKtXrDPlOJjSi1zMXvCxIxpkmx5Jm9mKihH5d4
	 MyW5xGm7sC+DXu12I6UwzqJebGkHv/FwBUmdM59Bbu0w09qqjQdt9jamGXoA9X4b5E
	 /a8H83KUKHZi/WMcC/IOKq1R9YmDnBlWUB8SxyIg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 50A4AF897FB; Mon, 21 Dec 2026 18:52:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5CE21F89874;
	Mon, 21 Dec 2026 18:52:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 617D7F80544; Fri, 18 Dec 2026 10:29:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=95.215.58.38
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797586176;
	b=LE7F3Lg0mCZoAqRt8LA2XfMAOVQLNWsxxrm+y+zAHoEGZJTkTXNV38s56dSsChn1qi8U
	 4v1MV8+5ab2ytFmoA3s9yCCOIusBfyuKxbCmYpVES2kvRZzR62cCVtmrXwiynGSRanKmK
	 geCUyjHRHmwe1nUn+ezaSEFflNalusU9uk9PkFpzSQhHkVutMwNidMc5qdVEfFXZM/Frc
	 BfMtW3pXDmeIjhRFeKye9kvfyaEUpM1gCSRvQ2FOSBGN6vDB+HOT6jHHfb5yejKgJq+Q3
	 fmFT6hUGTMThBSKsLmIhQlwrTqtW5gz+c06aPoOQ8JzGLYiDjN5vG+TTCGUBoIjpDlQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797586176;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=Yl8FKz/CI0y2TnrHG1Vmq+WNmkK0pLmPpYwni9RzSoY=;
	b=MCJaxSuEWxiZIEfOhnCC4UU/Ef/EsObUqmdyCM6aHe+gcvkC8JN/1qj9jBUU1Z+uPYhJ
	 LqjqIBp9Z3Ph/4pZBe+KYplY9vBj4+cp0MHjFKeNOHlPmYtl+PrEf4hwoab+nOm/IuzhU
	 5mx87a+fuif8GGVCiG1+acGA2GNeHKV5wwjp2KAc9442/7/Ka0kuQtnU5dn++fDbCo9Ib
	 FG6sHO5K3WafgzBTZkV54YoHQliq1FRkFEqlGmXQ45MQtR1rxPbTrAaIj67ip+xa8tYvP
	 fkdNdGejhqZAqO0erKNcf7GYF122ImbsKY4739qQKog0q5SWH8PCBD0oRDOBlCLn4BQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b="icbv/2L/";
	arc=none smtp.remote-ip=95.215.58.38
Received: from mta1.migadu.com (out-38.mta1.migadu.com [95.215.58.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0C049F80518
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 10:29:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0C049F80518
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=icbv/2L/
X-Envelope-To: alsa-devel@alsa-project.org
DKIM-Signature: a=rsa-sha256; bh=Yl8FKz/CI0y2TnrHG1Vmq+WNmkK0pLmPpYwni9RzSoY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797586174; v=1; x=1798190974;
 b=icbv/2L/WUPMx2PXnC17tSQWM6nZDIp6Fv4xWvgPOvPkD0tkGzBI+hFhe+uOrO7BrhC28/zn
 TBQWgOca3Le5ygjNY5YsKBa+M//IZH2oZeRFgubbFc2BKNuUeb53zzLngqMnnRvgDRfhyVGGSdQ
 Y/LbLLAuk6J9iN98TEJXdHLM=
X-Envelope-To: alsa-devel@alsa-project.org
Received: by smtp.migadu.com with ESMTPS id 4457c6d4963c14f5;
	Fri, 18 Dec 2026 09:29:33 +0000
X-Mizu-Trace-ID: 4457c6d4963c14f5
X-Migadu-Flow: FLOW_OUT
Message-ID: <2a9838af-892d-4564-86c3-17fb8e047237@linux.dev>
Date: Fri, 18 Dec 2026 10:27:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] ASoC: amd: acp: select RT721 SDCA codec for SOF
 SoundWire machine
To: sravisar@amd.com, broonie@kernel.org
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
References: <20261218083903.776845-1-sravisar@amd.com>
 <20261218083903.776845-3-sravisar@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261218083903.776845-3-sravisar@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-MailFrom: pierre-louis.bossart@linux.dev
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: PVHL5KNCARIETDCCBMX4JTYOQECBXO3M
X-Message-ID-Hash: PVHL5KNCARIETDCCBMX4JTYOQECBXO3M
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:52:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/PVHL5KNCARIETDCCBMX4JTYOQECBXO3M/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On 12/18/26 09:38, sravisar@amd.com wrote:
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> The SOF SoundWire machine driver supports platforms with an RT721 SDCA
> codec, but the codec driver is not selected and has to be enabled
> separately in the kernel configuration.
> 
> Select the RT721 SDCA codec driver so that it is always built along
> with the SOF SoundWire machine driver, as is done for the other
> codecs it supports.
> 
> Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> ---
>  sound/soc/amd/acp/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
> index 08577dfaae9f2..a3bff14026826 100644
> --- a/sound/soc/amd/acp/Kconfig
> +++ b/sound/soc/amd/acp/Kconfig
> @@ -158,6 +158,7 @@ config SND_SOC_AMD_SOF_SDW_MACH
>  	select SND_SOC_RT715_SDW
>  	select SND_SOC_RT715_SDCA_SDW
>  	select SND_SOC_RT722_SDCA_SDW
> +	select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA

nit-pick: can you keep the list sorted by increasing part numbers?

>  	select SND_SOC_RT766_SDCA_SDW if SND_SOC_SDCA_CLASS
>  	help
>  	  This option enables SOF sound card support for SoundWire enabled

