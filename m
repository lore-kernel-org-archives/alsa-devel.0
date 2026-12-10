Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9426F606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CEJjz8S1;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=vROSozvn
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 133116021B;
	Thu, 10 Dec 2026 08:40:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 133116021B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796888432;
	bh=NcgmbfzrgJZnLnr2n078dcR9Go82dRthPPzl3t9iq4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=CEJjz8S1P6XOhL7O265NO32GkdKAC518ArgCf5DFWBydGYtTtdZKc24qXfYWW7fR9
	 Tbo/us+4rlkOuuRikb5ZpzH+n57ZHBEID1aHYh3Qn/igebOEw2D0qrvoimBZtZFis8
	 3dVrc06I1D0s8dYy4dJdHfhMd9FTSkQ+v6GkkH6o=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 07607F80724; Thu, 10 Dec 2026 08:39:31 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5EC03F80727;
	Thu, 10 Dec 2026 08:39:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 52796F80707; Thu, 10 Dec 2026 08:39:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796888362;
	b=ZWTNMygOI6nfTn4qzjrXuk/6/qBOWcbJkc0PkCV3Blxh/J/Miv55xd80yaeOBrwXdXo9
	 o34x0ygcx561fYEc+DKJj5mnXcOSLEVkWKkmhKfyKrTLUIhm26B3dwSsCHIMfM68vPxcU
	 TAye6uKIHZGnKLvNmBKFwCpdydF4tEcJokfaaoLx5hdkcwMelflClAP3yC73VCBGAi3oq
	 Kqlo082COELaytUxNZIRage8P5/yZSBmYh2HUHTbLPnTNJpE0fKSrHO7oU0DRo/CaFabP
	 Dvh61GGEK0aFmU2IvqLghk2QFd1ddF8sd7LflxSgYrk9uSgcHYzcXAHaSCND+y90zaA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796888362;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=NcgmbfzrgJZnLnr2n078dcR9Go82dRthPPzl3t9iq4k=;
	b=j+lidlRJgtNjYC7FgYD1bphIkvZRilJ0PUsTaQsESerDh86GXFb/WmWCb5rcl/ti9LCo
	 s4OpP4nPHLAKx2pIvNJhmU5eqI2vG2MYqaHvUHZKb6hUHdP3IcPISUFH8YlGYtGn5WBX/
	 rJEq45KNFP2wPVxerOXEerwjpAAb9bGMKHn/347soIiexm3hfagrhK/XZn8WjyqYqnJ1C
	 jKDgrBeocj9nBfCy1X+YJKYTnIUH4ncUIexneq92F1gi+doHvcWJrDsyrM00K+pjgnpp/
	 r86VHEJgt921bnupvjzuic2KXWuGj1XX4N350+fJPShMVrKofHtZOfl8BPUHX3rTGQA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=vROSozvn;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 7E7EEF806E0
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 08:39:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 7E7EEF806E0
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=vROSozvn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=HiBnwu+eK3vV9cstKOZ4V
	MrrHW6w7WmswFvZ0ikdV70=; b=vROSozvnG7rSzhKPFw+Lt4btRsTEIK4qq+dQs
	Der63gMzcqVmqrh9O/6l2lA660GRLdoJGWc3aSXqVmgVYfoPp+iCGDboHwRORqBx
	VmiaApnr+ldOsuCnXsdiIxcbjBkTmqGxABJisiQk1vIyYnpc58tG706ihu+N3z3i
	YX2It8=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHUUYYVxprnLtJAQ--.647S2;
	Thu, 10 Dec 2026 15:39:04 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461
 speaker amplifier driver
Date: Thu, 10 Dec 2026 15:39:04 +0800
Message-ID: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn>
In-Reply-To: 
 <SN6PR19MB23031A4D5E001CD5AA267EF6FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <20261201060310.2982169-3-xiaqinghuan@mail.ustc.edu.cn>
 <SN6PR19MB23031A4D5E001CD5AA267EF6FC552@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgDHUUYYVxprnLtJAQ--.647S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF1fXF1xtw48GryDWFy3Jwb_yoWfZrb_ua
	98AF1Uuw4kJ3yftw15KFs3uFsFga4DAryrC3sIg3Wa9rykt397uF1rKFZYyFyxAw43J3Z3
	Ga4F93yxur4YkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbskYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l
	c7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73Uj
	IFyTuYvjxU7vtCUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sZ5KQIhAAksc
Message-ID-Hash: QQASPZBV3HMH6AUWAQJ3VJ655GVOTCGR
X-Message-ID-Hash: QQASPZBV3HMH6AUWAQJ3VJ655GVOTCGR
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/QQASPZBV3HMH6AUWAQJ3VJ655GVOTCGR/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

*** AI-assistance disclosure ***
This reply was prepared with an LLM coding assistant; I reviewed every line and
checked every claim against the tree, and the decisions and any errors are mine.

Both bugs confirmed and fixed: I2SEN is SYSCTRL bit 6 (bit 3 of I2SCTRL1 is
I2SSR's 48 kHz code), and the I2SCTRL1 writes use per-field masks.  Volume is a
typed "PCM Playback Volume" (DECLARE_TLV_DB_MINMAX(-9623, 0), no profile offset,
no magic numbers); "Playback Switch" and profiles wait for an ABI series.
Everything else is in except two: the .h split waits for the profile controls,
and the whitelist is dropped - you are right that there is no source for it.
The trigger work item stays because the sequence sleeps and the trigger is
callable in atomic context; I will test whether DAPM alone locks the PLL, then
move it or say why not.  Rates/formats/TDM/CCO_MUX follow as the next series.

---
Regards,
Qianhui Xu

