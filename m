Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D7B606A31D
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=lbDHSc0l
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BF37D6034A;
	Mon,  7 Dec 2026 10:12:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BF37D6034A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796634760;
	bh=DH/gzAapdm+oVzpt+truwiZKu149Wj7o3uNpkscEqOI=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=lbDHSc0lQ2rJ6tqGOb+Q9myJqn165cc9ELt4CE/B43Tatp64C40u4AB/Ph8BX/rIk
	 ks51VWGki+rKNg9LrC0bf8MtNOvzEEBXEXjVveFYPwbXo+ZG7ZzZA/ZTMEioMxNTjX
	 LnDbCJieddzoVO61DVtgoksfzeydjDlQw2Vo/yLc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6071CF80603; Mon,  7 Dec 2026 08:54:34 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 46C49F805FF;
	Mon,  7 Dec 2026 08:54:34 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 057FDF805A8; Mon,  7 Dec 2026 08:54:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796630064;
	b=AMo2COTJFxPMf7UcfH5iLAIqjJt4jbC12xPlHnFl9Yx/f0CCH90uaJmx1lJY7EvyZXuM
	 xB1TIdm+R+o8guIV+RBcx9Gr8Gt979oSiylY5UKzqKj/yU0u9JQljK1N8zy7vAuCgplcp
	 BF5LYuvfq30LTekmVNrx1IDgsTQ7eQoC0dffA2lCKY8WrV2OUmI+ulJCb5ByO/vOV1hth
	 66IAPc2f7cCBQDXs6N4FWs76aMFBoAT4HIBp9JjbRI0W4KqYrX1oGLzMrmS8LMsWymnLl
	 FifMsWs5fMjy/piBbuZhQyP3QjtgEKU7hMNFjaZNGWCmBdigqdiEvQ4WMD9lhOuyVog==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796630064;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=DH/gzAapdm+oVzpt+truwiZKu149Wj7o3uNpkscEqOI=;
	b=PplQjcDxZPQwadSlx7SQQq8S2sq/i2f2EwLOT9Xw3v8sIIsSsCkXEEsQK6LlaFExaH3h
	 co0mjTRohfu8U2ediwA22C9cEmbPTXzZ+Ee2IDQWZxoQCJv/i4j/bDIrhZ8nNLOHwHRBf
	 2t2KPiNTTHAO7gArsSH4XijWoVQO0ohfXEB40yzRy/umANAmDh4S9WBdF3xQPW2yfIZ9I
	 4SOQDZVu+J+UkfPC4MxKZb/SzaBR8ZAgKVGU+ymmDb5ui2eF9x942l1S4UmAbb2Ec2A1D
	 3jYLmZ5sOv+2oIrNxKKa15LrWrKBuMCitRjrGI4Yndyla70XMMxpegzWtCtT/T/bZoQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 5F369F800E4
	for <alsa-devel@alsa-project.org>; Mon,  7 Dec 2026 08:54:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5F369F800E4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eee985e9a51d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/924@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/924@alsa-project.org>
Subject: USB-Audio: Creative: Add Sound Blaster Audigy Fx Pro profile
Date: Mon,  7 Dec 2026 08:54:26 +0100 (CET)
Message-ID-Hash: GXXBNLWIZHMPHTEEGXFAKXUVSAM3NGNE
X-Message-ID-Hash: GXXBNLWIZHMPHTEEGXFAKXUVSAM3NGNE
X-MailFrom: github@alsa-project.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GXXBNLWIZHMPHTEEGXFAKXUVSAM3NGNE/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #924 was edited from galpar:

Add a UCM2 profile for the Creative Sound Blaster Audigy Fx Pro (041e:32b7):

Outputs: Rear Speakers (HiFi 2.0 / 5.1 / 7.1 on hw:X,0), Rear Headphones (HiFi 2.0 on hw:X,0), Front Panel Headphones (hw:X,1), and Optical S/PDIF (hw:X,2).
Inputs: Rear Microphone & Rear Line Input (hw:X,1), Front Panel Microphone (hw:X,0).

Integrates with the kernel mixer controls (Rear Output Mode, Rear Input Mode, Rear Mic Boost Volume).
[audigy-fx-pro-alsa-info.txt](https://github.com/user-attachments/files/35282217/audigy-fx-pro-alsa-info.txt)

Related kernel patch: https://lore.kernel.org/r/20261123-audigy-fx-pro-quirk-v1-1-5fbc574e25d3@proton.me/

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/924
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/924.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
