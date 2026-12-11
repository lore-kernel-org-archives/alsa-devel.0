Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C78606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ADUA05kb;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WhdiQtTi
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C44F3601E7;
	Fri, 11 Dec 2026 03:54:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C44F3601E7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796957674;
	bh=XdXrZgZhCi6zOUoWAStB9B0T2PHeQ5UYDnea/QDu1Sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=ADUA05kbT4T0FUr87VZKkxAG/m5jg+9WyYMNu+EbPF8/K5mnPAnuCQavxdz679kX9
	 /5uq9XZK1mhyugEFR5vUYpnirl8csrKz9qTdrtF66mkxjfYoisLwYZ91ddA2m5ae/Q
	 t/RDCht7Q3WgHUDtEKADE1v8T+POokkLmhqMKNSA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DAD31F806C9; Fri, 11 Dec 2026 03:54:00 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A8EBCF806B9;
	Fri, 11 Dec 2026 03:54:00 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2BDB0F80537; Fri, 11 Dec 2026 03:53:55 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796957633;
	b=cCm7Gd+eoXJNAJXyK0/hCpW8PW3RdsafNyvzVdMB0t3WTXsyrUqd5S5epqjyNkj61etS
	 SQdHSPVoqypQ/gRdvkMrEa2Vb/nFbRluQDe4PpLEUSZbRz/icWfN59vrlU2J3D8qmaFnZ
	 ct9T3JPIVfhj4ZtweLOBVRcomqnL6py0KmtN83vhoXON+Z+q+QOIj7YnuZw8gX2TFSZU8
	 lTXuULJvMvdNP5gZYVDjYbP3yJ55H2ec6HrIJvaBOtNbt0XQzwHF9XKEx0RQQ6X9MPdE/
	 /cVeDY3o3SYtU1zDOAr91vTfDQ+vfAeFmf7pys0ufgJmZa57Z4JqxwTCJwiUHnLDV0Q==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796957633;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=XdXrZgZhCi6zOUoWAStB9B0T2PHeQ5UYDnea/QDu1Sg=;
	b=SId1kfIPWmBREIlhp9gdmpz1BGaCqJRilj/sOnPp+WLDIL1q/bapCA5Us6cTnlO4PCKi
	 Pj0D02KzLMnVoBmrdeO7BheI1NqBViYCd+oOBQ1nBlN9/lSdKjJtd/rG16qURSQne5mDe
	 mk3rBiMv+pjS+C0tqQLSmOcsVJJtRkGNOzd/B7ie+nYgm5PCC0D4OC+cp0arAMSCJwgtV
	 6q5QPZSpx9tpH1aqLh0cspjVb9OFvZvaB5X1nf6sgUEcC3Ts16aDiPvSn3xJsLd4G5HWn
	 CuqiEdR0DUQeCSvDzOZeIkcsRLr8O/gJEo/qyLOZhWIGrJ8c4Ogu947thmtfXfQx8EA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=WhdiQtTi;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id 4F1BBF8049C
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 03:53:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4F1BBF8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=WhdiQtTi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=XdXrZgZhCi6zOUoWAStB9
	B0T2PHeQ5UYDnea/QDu1Sg=; b=WhdiQtTie7nRw5nc+hew7j3uPcbvjXMVdLW04
	y8c8pxhgHIDGrCTkw3cIkIEudK97mbecmp9fw1ayarmjVOm6elgQY+QB788kkpuH
	BUrhm8RNir3+xPi8A27BiazZJ5BqLcoYw12OKlNzvjlBuIPriogqkxdpCAaZlAvf
	ux2bI4=
Received: from [127.0.1.1] (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDXTTK3ZRtrI0ZPAQ--.197S2;
	Fri, 11 Dec 2026 10:53:43 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic AW88461
 speaker amplifier driver
Date: Fri, 11 Dec 2026 10:53:43 +0800
Message-ID: <179695762304.3297925.17879816920864771428@mail.ustc.edu.cn>
In-Reply-To: 
 <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn>
 <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
 <730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn>
 <SN6PR19MB230366BD51EE222BE992EB45FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: 3pYKCgDXTTK3ZRtrI0ZPAQ--.197S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jr1DJw1fXw4UJF45WFy7trb_yoW3Awc_u3
	4ktryUGws3GFZ5JrsxJr42vasrW34xGry7Wr4ku3s2gryUCryUZr9xKrsFy343Xay8JFWD
	Jwn7uw17Xa4Y9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbakYjsxI4VW3JwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr
	0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxU7dbbDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sbNiQAUgA8sK
Message-ID-Hash: CLS5XFSLD7NXYDLZS5FZESAHW6HZ4B2Z
X-Message-ID-Hash: CLS5XFSLD7NXYDLZS5FZESAHW6HZ4B2Z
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CLS5XFSLD7NXYDLZS5FZESAHW6HZ4B2Z/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

Playback regression: none on this board (SM8750 AudioReach, 7.4-rc6). Suspending and
reopening the speaker sink reproduces the window you describe - DAPM powered and the
PCM in PREPARED while the trigger has not run - and the amplifier stays fully powered
down through it, PWDN kept, because the work item gates the whole start on running,
which only the trigger sets. Both a cold start and playback through the running stream
complete with rc=0, and dmesg has no start failure, PLL lock failure or amplifier fault
for the whole boot. So the split point is equivalent here by construction: the lock
poll cannot run before the trigger. No incremental patch needed.

This reply was drafted with an AI assistant; the state sampling and the dmesg counts
above are from that device run.

