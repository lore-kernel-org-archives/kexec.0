Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35CE606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OW3iZra6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+cFdqAV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NFYGuNOwvLXhDa5XXKlpud0aaHKj8OMl1pTCo6s7T80=; b=OW3iZra6aTHEd0
	Q3rkUWkd+5agq5mQtizKO60rWRWiO+RSAcWDyUO4tA6XweEsUqrqXj5Rff+16wJbIBvWxoII3TgHj
	1Ud6yaC50L2TXtAiwyvMCP+j7ENfYAX2CBB1cVQQh5O39o21doNLj/TLP4+6kt1pGgXRlTXxfvAJp
	/g4vfgzJtU/dPcRhYPka6Vmf6lmhDTQI8Drua4fg36gh6bxnkqb3StM15f1R/5bPbI5j3YOllMGPZ
	OcAxcDvrjyBqSDwvMv656tQ6Xt3MPkzjG04PH2ju+01N3HfKRdHv8kLXfkGGmYTglKz25wERcldT1
	UpyQk96ZHlqMFP9tNKig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxVm-00000006Av7-2hNA;
	Mon, 14 Dec 2026 04:18:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxVl-00000006Aun-3F6T
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:18:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1C7860CC9;
	Mon, 14 Dec 2026 04:18:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFB291F00936;
	Mon, 14 Dec 2026 04:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221884;
	bh=NFYGuNOwvLXhDa5XXKlpud0aaHKj8OMl1pTCo6s7T80=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f+cFdqAVjQwhMlVog6y4UiM/+F48JwtimVDbwt00HUrEQ6vu04+UH/bDuaVelp2Y4
	 xSAdBLEckL3HgierL0w362mN41rBa+g9HJcpAHivi2D7sXQVkPnyqZCcluFA712Da6
	 qeXs6MlfnMzM/uzEix9PYxK7tajwYow+HHTbHtJmkd8PXr4cjb8q9A8KIRj1jry4w0
	 4X9z1ArhvBQyyG3KNMN3llsSlQYfQUnxSATGfO0DucTtsmUAIqhdp3JMf4B2yAC2Dv
	 XL4jN2CdBqXtKZfhYvBQxmDhtx7rQqJCnt6fI2o5PiHxPD85hJ6lieJUtEeO1k9aFt
	 6SgIfH7waTCNQ==
Message-ID: <sashiko-outbox-267787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH printk v5 0/8] Introduce policies for unsafe flushing
To: "John Ogness" <john.ogness@linutronix.de>, "Petr Mladek" <pmladek@suse.com>
Cc: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Breno Leitao" <leitao@debian.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, Rio <rioo.tsukatsukii@gmail.com>, "Bradley
 Morgan" <brads@mainlining.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Gal Pressman" <gal@nvidia.com>, "Alessandro
 Carminati" <acarmina@redhat.com>, "Pnina Feder" <pnina.feder@mobileye.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Dave
 Young" <ruirui.yang@linux.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Bradley
 Morgan" <include@grrlz.net>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEJyYXVuZXIgKEFtdXRhYmxlKQ==?= <brauner@kernel.org>,
 =?utf-8?b?Q2VuIFpoYW5nIChNaWNyb3NvZnQp?= <blbllhy@gmail.com>, "Petr Pavlu" <petr.pavlu@suse.com>, kexec@lists.infradead.org, "Gustavo
 Luiz Duarte" <gustavold@gmail.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>
In-Reply-To: <20261213041727.551897-1-john.ogness@linutronix.de>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 04:17:58 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko has finished reviewing this 8-patch series:

- Patches 1-5: no issues found.
- Patch 6 ("console: Support unsafe flushing for panic/emergency..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 7 ("printk: Add unsafe flush points for panic+kexec and..."): 5
  potential issues (1 High, 4 Medium)
- Patch 8 ("netconsole: Perform unsafe flushing on panic and eme..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 6-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213041727.5518=
97-1-john.ogness@linutronix.de

