Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BB0606A339
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=VnbBAhmB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxGLgCtk
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2E43A60369;
	Wed,  2 Dec 2026 11:43:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2E43A60369
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796208200;
	bh=Mb9sx4bR6uz72ryneuZVdKlowh3C3gcf8EKJp4UumF8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=VnbBAhmBzJwYWqO/w6kzU9L9e6Gyv5XMCX6DqWowqxDDVXPc8/ElAHYXfms09uZiY
	 1x/zvbzYFRly9YE5IJYmBspB8uIwzc+Mo1ZGIJF5AUSo3AV32mljHrD4x/2U7vOW3E
	 XTQ9pqM9Oe8hA8rM0NQa9yWvERp/E+LiLis27uUk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BF5CEF80C07; Wed,  2 Dec 2026 11:35:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 93E7FF80C07;
	Wed,  2 Dec 2026 11:35:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8F037F8026A; Mon, 30 Nov 2026 16:33:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796052825;
	b=WmoOiVIveZS0AtWmaCp7xqFmhO6nOg8fUtCNHLjeDO3gsN0pn5DIETQFy2XWJrlhm6sS
	 vica4Ffi8pq9KA7pj0ri5DOreIKh6ITyDqLdtLBQoZz0ursmE2tSNNzE91ca3mHT+K0HK
	 0yITUP+x0hntSpL08xtWuIPIPJpHOxN1w/IsCi7N33YJimAnBd9mBrdniGsBZyLLHzWQ4
	 duHUacIjtQF36eDqLEB2C9Me17OfMJZWSGCiTWyUOSIGmAv1Hm56XxhaagOVcofxMyPOt
	 UrxCXwx6PknUiofItts9CCmN/f8uH+uLV3wbU+YH0lOqgYjqso6FB0mF9FDxgoOW5HA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796052825;
	h=DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:From;
	bh=Mb9sx4bR6uz72ryneuZVdKlowh3C3gcf8EKJp4UumF8=;
	b=RJkrXVGV2B3K1WMHj8bPRwNTuWBJQE/d2AR/AUQETPhmqbbfODKEGiKhNB/duh619G+s
	 VvV87O/1xSTQX/K4vmOM3QZm+naTJQ06PKq1z9ZAJnsoF1YRFxaOdkbrqW86g3O9XleBY
	 P5GhM0jhzLa+dgeytMKLB5K6a6oGA4rn7RsfwjxH4rwve1WmjxeR3KVNH/X6YcXmjy8kB
	 SiFtaA/Md/SkShQ2gcVK6jgJgaQoi9mxLBBCalVfEt6hvKteZpclHNB1aLph2Kg6PBY1t
	 NMzOUtoNiqFOCnugRgBnOmfVi5utsjTlGdqpp+JmxVdgQKbYZdhMY/rrYK9KkZzUNYQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fxGLgCtk;
	arc=none smtp.remote-ip=172.234.252.31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 821C7F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 16:33:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 821C7F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fxGLgCtk
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D7F2E4448C;
	Mon, 30 Nov 2026 15:33:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7428B1F00923;
	Mon, 30 Nov 2026 15:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052820;
	bh=edXd2X6Um7CMnBu5GwioJy1JSgLM7470nJhHxyCv+XY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fxGLgCtklUY4g5F/elcZemt8YZ4JhLJboKEImb3YdUpx7SzyoksuuZeZvuql/B/eY
	 JSFk/zeFLfZIAQzFiqrSx9jZkhk9JoKG80M+0fBnk0/j5dRxVCEoH7smM7a5CZfa6r
	 Bn/g3VSBYMf42as/9GLrdarbfxG47ez8mwbitfr0msZI+TVw24rnw5s6eAMHLnJDa0
	 qsNCw+XaDqHVheIAsB8EUn4q/BPoTTyruaDAFM4j5j/YN9adA9iAndhMNMzfUmNHpY
	 VImLxeobrGF518SFm10FHEU1Jf/Zn2TlfImQgyWwcRnjBfEVmW8h3jefq6/bO25J/n
	 VaUquimcUi0QA==
Message-ID: <30dbe37c-005a-481c-aaef-90a7ee0a288e@kernel.org>
Date: Mon, 30 Nov 2026 09:33:38 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: amd: acp: add RT766 SoundWire machine entries for
 ACP7.F
Content-Language: en-US
To: npoojith@amd.com, broonie@kernel.org
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, pierre-louis.bossart@linux.dev,
 yung-chuan.liao@linux.intel.com, Basavaraj.Hiregoudar@amd.com,
 Sunil-kumar.Dommati@amd.com, venkataprasad.potturu@amd.com,
 Syed.SabaKareem@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 Poojitha N <Poojitha.N@amd.com>
References: <20261130152104.3803413-1-npoojith@amd.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261130152104.3803413-1-npoojith@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MailFrom: superm1@kernel.org
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: UBQJZMLX5VH53WPMAGRF2E6ECTPFO2D4
X-Message-ID-Hash: UBQJZMLX5VH53WPMAGRF2E6ECTPFO2D4
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:33:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UBQJZMLX5VH53WPMAGRF2E6ECTPFO2D4/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>



On 11/30/26 09:19, npoojith@amd.com wrote:
> From: Poojitha N <Poojitha.N@amd.com>
> 
> Add RT766 SDCA codec support to the ACP7.F SoundWire machine table.
> The codec sits on link 0 and exposes jack, amp and DMIC endpoints.
> Add adr_device and link_adr descriptors for the two supported RT766
> revisions, which differ only in the version field of the SoundWire
> device address:
> 
>    rt766_VA0_l0 -> 0x000030025d076601 (version 3)
>    rt766_VA1_l0 -> 0x000040025d076601 (version 4)
> 
> Select SND_SOC_RT766_SDCA_SDW from the AMD SOF SoundWire machine
> driver option when SND_SOC_SDCA_CLASS is enabled, since the codec
> driver depends on it and a plain select would not satisfy that.
> 
> Signed-off-by: Poojitha N <Poojitha.N@amd.com>

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

> ---
>   sound/soc/amd/acp/Kconfig                |  1 +
>   sound/soc/amd/acp/amd-acp7x-acpi-match.c | 52 ++++++++++++++++++++++++
>   2 files changed, 53 insertions(+)
> 
> diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
> index 1b492a9ab582..23ce610eabce 100644
> --- a/sound/soc/amd/acp/Kconfig
> +++ b/sound/soc/amd/acp/Kconfig
> @@ -158,6 +158,7 @@ config SND_SOC_AMD_SOF_SDW_MACH
>   	select SND_SOC_RT715_SDW
>   	select SND_SOC_RT715_SDCA_SDW
>   	select SND_SOC_RT722_SDCA_SDW
> +	select SND_SOC_RT766_SDCA_SDW if SND_SOC_SDCA_CLASS
>   	help
>   	  This option enables SOF sound card support for SoundWire enabled
>   	  AMD platforms along with ACP PDM controller.
> diff --git a/sound/soc/amd/acp/amd-acp7x-acpi-match.c b/sound/soc/amd/acp/amd-acp7x-acpi-match.c
> index b71060c9ecb0..a71f8a792996 100644
> --- a/sound/soc/amd/acp/amd-acp7x-acpi-match.c
> +++ b/sound/soc/amd/acp/amd-acp7x-acpi-match.c
> @@ -131,6 +131,42 @@ static const struct snd_soc_acpi_link_adr acp7x_rt722_only[] = {
>   	{}
>   };
>   
> +static const struct snd_soc_acpi_adr_device rt766_VA0_l0[] = {
> +	{
> +		.adr = 0x000030025d076601ull,
> +		.num_endpoints = ARRAY_SIZE(jack_amp_dmic_endpoints),
> +		.endpoints = jack_amp_dmic_endpoints,
> +		.name_prefix = "rt766"
> +	}
> +};
> +
> +static const struct snd_soc_acpi_link_adr acp7x_rt766_VA0_l0[] = {
> +	{
> +		.mask = BIT(0),
> +		.num_adr = ARRAY_SIZE(rt766_VA0_l0),
> +		.adr_d = rt766_VA0_l0,
> +	},
> +	{}
> +};
> +
> +static const struct snd_soc_acpi_adr_device rt766_VA1_l0[] = {
> +	{
> +		.adr = 0x000040025d076601ull,
> +		.num_endpoints = ARRAY_SIZE(jack_amp_dmic_endpoints),
> +		.endpoints = jack_amp_dmic_endpoints,
> +		.name_prefix = "rt766"
> +	}
> +};
> +
> +static const struct snd_soc_acpi_link_adr acp7x_rt766_VA1_l0[] = {
> +	{
> +		.mask = BIT(0),
> +		.num_adr = ARRAY_SIZE(rt766_VA1_l0),
> +		.adr_d = rt766_VA1_l0,
> +	},
> +	{}
> +};
> +
>   static const struct snd_soc_acpi_adr_device rt1320_l1_single_adr[] = {
>   	{
>   		.adr = 0x000130025d132001ull,
> @@ -553,6 +589,22 @@ struct snd_soc_acpi_mach snd_soc_acpi_amd_acp7f_sof_sdw_machines[] = {
>   		.fw_filename = "sof-acp7f.ri",
>   		.get_function_tplg_files = amd_sof_sdw_get_tplg_files,
>   	},
> +	{
> +		.link_mask = BIT(0),
> +		.links = acp7x_rt766_VA0_l0,
> +		.drv_name = "amd_sof_sdw",
> +		.sof_tplg_filename = "sof-acp7f-rt766-l0.tplg",

I'm sure you're already aware, but just to make sure it's noted to 
anyone that comes across this patch this topology still needs to be 
upstreamed too.

> +		.fw_filename = "sof-acp7f.ri",
> +		.get_function_tplg_files = amd_sof_sdw_get_tplg_files,
> +	},
> +	{
> +		.link_mask = BIT(0),
> +		.links = acp7x_rt766_VA1_l0,
> +		.drv_name = "amd_sof_sdw",
> +		.sof_tplg_filename = "sof-acp7f-rt766-l0.tplg",
> +		.fw_filename = "sof-acp7f.ri",
> +		.get_function_tplg_files = amd_sof_sdw_get_tplg_files,
> +	},
>   	{
>   		.link_mask = BIT(0) | BIT(1),
>   		.links = acp7x_cs42l43_l0u0_cs35l56x4_l1u3210,

