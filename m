Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF353606A686
	for <alsa-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=S6HUlmdo;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JtfgYlGj
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 96DF560175;
	Mon, 28 Dec 2026 13:58:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 96DF560175
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798462747;
	bh=l/S4LocfI56IohDCEJ3Xrr48L2IrejHBSG4GQ46sfw0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=S6HUlmdo17/sFl8nXqtuoP+ZR4gcoLgcskEVhf1PgBMIhzQ0Jn0oCvitdG/6GWuYF
	 c0/WpYZP6Thayb6gpUljGgGriQdGVjYdrKxkh03boXMwmDxCi07odJ1G9MCCT5uq3o
	 Kn6Va4YndUSJ3j/svNqGthGaddPur5Qeod3oybao=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B0C3EF805FC; Mon, 28 Dec 2026 13:58:34 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 63FA2F80600;
	Mon, 28 Dec 2026 13:58:34 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E5570F80538; Mon, 28 Dec 2026 13:58:28 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798462705;
	b=nk0zjAjpWYuBVXo/2GO1Q2VL+Vfu2O50snKpCLrfYtoN3XiP8kdZNOREPurC7xk/dt6X
	 C/aoXKfOsS7VWR7jZjW4dmy5nlhZe4W8UHPTsFss4NLjxZwEh/cecbIUoY1HqGzQHmVjS
	 vWG9divdBOJQOV8hJkqRswt5jNiqHg3w8XnMIQsFsWtdpT2L5RClE5uTYirjzqKEMHF/f
	 GiI8iNXpzrL4gBmHXCj+sAnI2f4XLmBvfozB0XynnX1qpy++qTC02+Atyl1m3VbRX5H4N
	 pyFjNLlBpldNmKwuQvTVz8UtOhv4kA7nGXPFTitd8to1DgEwt9wC03sbxmsZw9dv0bg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798462705;
	h=DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version;
	bh=l/S4LocfI56IohDCEJ3Xrr48L2IrejHBSG4GQ46sfw0=;
	b=LAmWRRYgKAkWlonCTD2cUoflo7n3dOuqG2RiPhB1RkA97e/Dzf3U9kCBLPRXQTk/Yk9h
	 voG0OD6WvhyM1JtNcu1K34ch/UlrUzYfjWELWIUI6tGwDQUxVXkuKALGtrTAslFpihVdW
	 03mnriSU8MBSOE6J0Zcq7ESesaINi/XR3Y7mTt2j6E/H+YDmXbd/lMdAy2cYXMb9p3XIY
	 nIX5ID2thUOsuC3TddCYFh8KXbLrquOPdL03A/bqzCFfkuXOcepPv8vIdX11PapMc3xLJ
	 ay8Wc+0JIrsSWHrci7f8u5OV837Vqh0TM8yBXN6MBDw3rpmWMjOnbAb+rNd74PjApAg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org
 header.a=rsa-sha256 header.s=korg header.b=JtfgYlGj;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D3A4FF8025E
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 13:58:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D3A4FF8025E
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org
 header.a=rsa-sha256 header.s=korg header.b=JtfgYlGj
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 63EE961239;
	Mon, 28 Dec 2026 12:58:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EDB1F000D9;
	Mon, 28 Dec 2026 12:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798462701;
	bh=t8EOT/7LI++18yIQXXXZ0gYfO16tsiT4DlK0pIWCYNU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JtfgYlGjZz1cY00iDTatxSi/dhhsF+8lg1pa2AtP6dO6anKYBMmtW96IQCT6aKYnt
	 fodwlh939IJwlm21YH+jaymMSWqhsG9XITphdhODYAlxPEhDWTZ7q9G6D8dr/40sEF
	 7HGVQX7GXW/trpb0ZdXLWowI7K1rbF62KNNaSWqM=
Date: Mon, 28 Dec 2026 13:58:54 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: River Zhou <riverzhou2000@163.com>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev, srini@kernel.org,
	david.rhodes@cirrus.com, rf@opensource.cirrus.com,
	lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz,
	tiwai@suse.com, i@seaslug.moe, j@metarealtyinc.ca,
	arpith99@gmail.com, hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com, linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Message-ID: <2026122843-sandbox-preaching-c14b@gregkh>
References: <river-03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <river-03-audio-cover-20261228@163.com>
Message-ID-Hash: CN3FC6HHMUE65YQ3SFU3SLJZSQQMIFRX
X-Message-ID-Hash: CN3FC6HHMUE65YQ3SFU3SLJZSQQMIFRX
X-MailFrom: gregkh@linuxfoundation.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CN3FC6HHMUE65YQ3SFU3SLJZSQQMIFRX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

On Mon, Dec 28, 2026 at 08:49:11PM +0800, River Zhou wrote:
> This is a corrected series containing only patches authored by River Zhou.
> The earlier mixed-author series was withdrawn.
> 
> ASoC: qcom and codec fixes for SM8250/Y700
> 
> Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
> with Linux 7.3.11 and the corresponding board support.
> ---
> 

You obviously did not even run checkpatch.pl on this series :(
