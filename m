Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220F1606A322
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 20:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rS8XKD9D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foUP8cII
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b6de/tiZqqv2AoV0Di1cF3LsfNe9fxAywHwrNag/y6g=; b=rS8XKD9D3otXac
	PNrRLsprYcXyKfBzAy1Qpqg5qC8wbH98Y5N60HbtkLTXplZ9c4NvUWa8r/MyBmLI9CwhgQ6TCQOs+
	Oedmhe8ee/FcqGUELdf46aHBZrHd14ikP0cvg68RrTSXASB4h5owivm9TO+svvyXqXwAqA15MM33D
	HP0qNIgj/0P3qZzZZYMWm+BcVUvcYwt0Hrli5WCEsrQta3HSaOkGgQVOOGaKpk47qPy+WIgmNadTQ
	SDDl/IIb5vynyv8PHPYPq6YWgJ42G6klhG8mJAAGmew8M76nxsiSwu1Z+flWXz+/LPRT5eo+cB4yd
	DSTTHGG7T4e/OO4NV7Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZAQ-0000000BZ1I-01vx;
	Tue, 15 Dec 2026 20:30:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZAP-0000000BZ15-1OpG
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 20:30:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5C594224C;
	Tue, 15 Dec 2026 20:30:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159F51F00936;
	Tue, 15 Dec 2026 20:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366632;
	bh=b6de/tiZqqv2AoV0Di1cF3LsfNe9fxAywHwrNag/y6g=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=foUP8cIIIumvc44AfMqO2C6m9CBw8XPamRNFe/eFjyAWAUqXCDjGEiytQASIxhz/H
	 n8S6a1Y9mG4VUFZTVbkHIaqtR6vXYimuRLUSDmGw/hzwVg/AP4T5wDGEtnUmiuAWZT
	 cHtZ4rmZAyvJq17NhDL5OIJgDefRg/E/7ylwFPlWPU694R/1IC8Uv0gV59QNDF6r++
	 0ogC5vYSXGPjfi6Enypnu73ndfLZKbiS7ill3nJLJoMxWKQCDrXqK98I3rWMHZS0MP
	 rTdv+zqItIx4e5IuG85x576a9yjmK+KciMnaEnyW4XyH6h8Fh/83vQ1k+Id/c87KLm
	 pPCiKXAS70nqA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 15:30:29 -0500
Message-Id: <DNLLAMKH8TH8.3CZBYGNU1VMFG@kernel.org>
Cc: <rppt@kernel.org>, <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <kexec@lists.infradead.org>, <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "David Matlack" <dmatlack@google.com>, "Pasha Tatashin"
 <tatashin@kernel.org>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261211042352.276765-1-tatashin@kernel.org>
 <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
In-Reply-To: <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 2:54 PM EST, David Matlack wrote:
> On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Pasha Tatashin <tatashin@kernel.o=
rg> wrote:
>>
>> Live Update has a new mailing list at liveupdate@lists.linux.dev.
>>
>> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
>> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
>> UPDATE.
>
> Will you be enabling Sashiko reviews for the new list?

Thank you for the reminder. Yes, I will enable Sashiko reviews.

--=20
Pasha

