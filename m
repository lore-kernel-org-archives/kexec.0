Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DE2606A31F
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 19:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uIJag3Ya;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oIx22LZX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=; b=uIJag3YaE6mchSCtb5o/Rl97uE
	U9qWEHVFBlAOe7vHpCNXnDahccu7Lc4nKvpOezFFFdTtrhDLgHWn7s1S5V5Fb6d4Co3eTifSkROLv
	IaTOPk2aGRFj1EeVwqdvLQk931HpwiW89r5aO4xRZQQV2KnCE1khFjkjGx71U3EzVOkL0y99OQDxp
	MXH46QjxZq2RYTbSoj9bt3YxPNWGnOWjj/mmQiEb7YfCm9SjrBqtD1PNxjA3Xi3SpGPN8hdVdfqLt
	DSCByGTFrR8NpuFn58S83+VWeU/g8lU434ab655TW6XpJEvS7Qg3q4RkujSZnCRniHliYvJSVCQXB
	QIigK0zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAo0-0000000GhXW-0PeA;
	Fri, 25 Dec 2026 19:18:20 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAnt-0000000GhWC-2dxS
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 19:18:17 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso23595565e9.2
        for <kexec@lists.infradead.org>; Fri, 25 Dec 2026 11:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798226292; x=1798831092; darn=lists.infradead.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=;
        b=oIx22LZXsnwxGG6lYabjqF0PVTNJwQuQ7y2vgKZ1+NVcQkTJ2YqOPUvKEYHkBGcJ2o
         htz+Yf1YVjw4crbo+iMohzu0xuF+AkPxtuekcLCikeKjmTtHHsFC5wmp3eIO2RW73oF6
         vlC4iVPWEdzi9a0pwHS8mqmIE8Ob8zpbyqhKo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798226292; x=1798831092;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=;
        b=kyntkigDUvvPOZifsXP9ib/RCZt9iO/bKV1uz7qg1pyNuHvVs6MtKxydPjTtGe3s7q
         KIotvT0wPUGRzXQgYxihvtrhjy04lCnqu06nl8IyGoRw3HwOHXkVOclOnWd3QL0LJ2do
         7Ex3r0kTybfivRF+6QQXjyrvXogNEENyTMmBZD2MDlJOprPul3O2knVnZGAqvpD+SONp
         T73/VLsJ6aaw3mZ0ClGOronJdc15L28lVx28x2TeTgcFqPSu5mMBthdl6HkGagT7yjZe
         0SZ115m1/LaBptSlqn/2i9CEhaVjSuqdoyfn2ZOGysKSE03n1bQRCOEO5MWXHlxDo7uf
         LIjg==
X-Forwarded-Encrypted: i=1; AL+hErFxzk2KPJxx4cch3NE7XcyOwuWh+pfi/di6CJKpNQSo3jzcpakldEkt0+5HzucBTejVt++MHw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEeWAn9sRK2PDaDS5e/6uK+7Hqn2PkEFYxy358roFb5Z/+JsAry
	Y1Sy0KVdfUxxJgEF77OQBLagYcd9XxZa6ev+4SSfbPnD/ilq1PMppM+ShGH8wX00YfQ=
X-Gm-Gg: AZFdTZd9U7WYzt9FRX8zcKhd29hYPOj2A3t1IHnY9mt5ur5Fpf+KLmvKcPyBPHPYKgo
	KjHN9SBoKdzD4dqxEAXW6dfwj49cI2fnajiOSOXERYowfESt0pXFq09hgGomEoxvT+VCT9fFEnD
	2NNRbAjQH03QafhTzHdIDBNlGFUWzGVVqJMM+GteFfJgGy0SrjuUHNmyiuzDhNZrv7EZyKgkDOg
	qX9HfNjaAFnixMOkEkEuv7iuxTODr8s6u2J5WkUgXI/oDl5lvzdon/OJZwNJDNaLXSjUTI8llt/
	XNoyPp+yHAw8YczsAIVmyOJhvxYDdMc6I84DTR6QF4BRah3TYqFV0p/981M/uL50xfZUX9MRQ50
	2hxLpVzHlGyU0HtAnFkd7Inkuq8bcXGIVrNERjDYqhDD2xxF+dJy97VJctidBuJp2TJxC4kfQtn
	sX3BbQXHbTqe1l8BSrziHJ9LcSgZlnlHyLd4vgaF9LWT7gqzdNJKGWuGw8T/oxA6P55eEkhAFR/
	jqvy7l0iVow7rYiNS9foqTBwp5ybOsTvcWF/MvZut4oFwxsUJB/e5rq8xAMoS+ffMWyLshHMKg7
	LJzE09rzza4/GL60c9TkycFo1cUNywKgIfdONr+z/tb4WxsTnMtZw9d2Urj4DSRkzfh3Uu0CifB
	p9jCAETG2A7rJeLtMkFf7bvq4zmqwkGth3q3BZZqS65m8Gtd1cH5Jv/1YgRFvWKrzdZJW4cMYU3
	6arK84udTI5/p8145oLWTdF2ciIuX/trE9pYuII/pXQ0CJHGyZc94qq2kLLVi+5wkqlslP5qORX
	QushNxn
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr207644025e9.34.1798226291854;
        Fri, 25 Dec 2026 11:18:11 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm440508825e9.8.2026.12.25.11.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:18:11 -0800 (PST)
Date: Fri, 25 Dec 2026 19:18:09 +0000
From: Chris Down <chris@chrisdown.name>
To: Damian Dinoiu <ddinoiu@amazon.de>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, David Woodhouse <dwmw@amazon.co.uk>,
	Evangelos Petrongonas <epetron@amazon.de>,
	nh-open-source@amazon.com, liveupdate@lists.linux.dev,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 11/13] liveupdate: cpu_preserve: Check parked CPUs by
 hardware id at boot
Message-ID: <ay7Bcexyv5eql8Tc@chrisdown.name>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
 <20261224124132.27270-12-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224124132.27270-12-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_111813_782725_D2457A4E 
X-CRM114-Status: UNSURE (   9.09  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damian,

Damian Dinoiu writes:
>refuse the handover: hide no CPU and keep the previous kernel's CPU
>memory reserved, and let the CPU files of the handover name no CPU.
>The parked CPUs stay parked, since CPU_ON fails for them. Refuse the

Well, that only holds until the next kexec, the kernel after it can reuse
it while the CPUs are still running from it.

arm64 already refuses kexec when CPUs are stuck in the kernel, but a failed
CPU_ON doesn't count towards that. Maybe a refused handover should do so so
that the next kexec fails instead? Either way we should think about this
more.

Thanks,

Chris

