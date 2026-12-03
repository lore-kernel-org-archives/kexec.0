Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB137606A322
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 02:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2milU5lr;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C4ynNkol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4qMuTehZtFsgKi7aRKLk2ykys64b+E9kquLylSjbtfY=; b=2milU5lr9rzB36ss+NwFNRRwJ/
	1xNVWZwcEsz/oMnx7TUf/bEvVf2g5Hsb3dOW5VeUc9YLFuj6OY7hGaWApoKzh88q6jbjzCPr8jhsL
	Xxm9JRQAdHIxMoVpbP3/vxmAfSROXLNYJX83Nc2oX+3eAwaDFsSbyy8TspaIFZ0jvO6j/l18X/eiR
	R6NF46y5M0WCE0kha+vOKuS8IGkby0omTbvCDaYVe5OalCRkiOgi2U0rP6Q79c/lgc/YHEg4nMcv+
	vOQdP7Q5qPcmeMBTPjlyp9WIAx9Wsh982UIX8AmRr1F5YAWsKMR/RDEBbKqxh9F53m005QbGccS5S
	t0Z8tPWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx1r-0000000DIPA-2G7p;
	Thu, 03 Dec 2026 02:58:39 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx1f-0000000DILk-03V8
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 02:58:37 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67db89857abso14690638d50.0
        for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 18:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796266705; x=1796871505; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4qMuTehZtFsgKi7aRKLk2ykys64b+E9kquLylSjbtfY=;
        b=C4ynNkola6wjGMW9AxOotZsN+iRToaHIGhQ6EFwA4+r7ZLU0mXwccndfF6OLm3WtRN
         Y4xTx8jlS4qr/aUQVjhDYwLrhQPa0PyWsWfdCYWJRpf52k29DGBgPG+J4PzWvxiqXqZd
         IJhPmJGoQVPg5em2nsIummQj5eGaU8vgjUEac=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266705; x=1796871505;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qMuTehZtFsgKi7aRKLk2ykys64b+E9kquLylSjbtfY=;
        b=sjtoS84ndHEGdrGrjcAOmencD+tFDPh3YJ0GRzyP3jLX+4xBV91hb4xzsuwU7ITkO8
         bdioPAdJKSSUpa7lohTThfAS8oA7vm5vE2eK4z/tbVI5hgjOynbLHBDLBijzD+dOaX9w
         nyUJq/sGJ1UOEb/PnalB3kQ+8jU8lzAdLPexqYiZIGppGfwwT1xDoDIx45bAnkF9wc2S
         616QCSX6CvttCGKRRUIxlpTeumf2XgxYVKpF5wzpiX5+7f/D7Hn0aVv4wqs8hotKj2Kl
         s+TxC15zqURLJ6iQtFloGqpuAU+2iQQ3l39A+Gs/aKXNQ4I4+Kn4dT6wWip5zsnM15IG
         0EjA==
X-Forwarded-Encrypted: i=1; AL+hErE7HGll0xeZHxAGzI634sY+LPv+Xuz0u/REcO+us5k0rYiUdgmi73ISp5CZbGMjZ9O7bEAqPw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/3CPv4eYJuC/WMHhdEwCHz0zh9K9YiL+nH7F5O8RrvAJib+jtS
	YkrigdijApHqKyFdUrybkIy5I4HiHuhA57QpXbE64EZdodUcXOEjElNKsHkGTVhaLYY=
X-Gm-Gg: AZFdTZfZRwOvbW1OMoRvRxHGX1gf6+7f9DTQPZmqgCvjVwDT9nZGjJMrxO14+uUxCmL
	4LC0l1LXnnvV/y4aZCgZvKuG+Iu+3xCQ8ulXxMQks8HzqUYo+RyuL0vAqqPvrVtE0DFGsIAM3qq
	fSKyAfD9C0ebs/oQ6L6dncLAMtjkgRT//EnuFzOolAG0ilH4029kjzs1vSaHA9vTHjxAeyJxPp2
	q99RcKsyaKWwdCMNPKidXCP9BbtkjD5oV4ft1OpO4gqgTz1X55iD0T605OsGQoEnogunRMVbGDL
	E1x+CL+KzRUIGMFwIo3liN3u6dXOkxK8uHxR1U7nwwx57KGLc5yMLTKyepkrpfdwiJLsBxM5eQD
	l8lFFzsXz64QanSRdmDEPK21m0S9OJ5xPsypQDWW3rjKrUUezQsoom2gNC6oT8+jb3ctZPQlGtM
	v9oceVRr5AMaUQZewGkgo30yI/vJFhCNxPavWVgaka/kJ4uamLkQpAFo4y1+yqzfh/pLsMWqHt9
	XzXguaAqEGxWrO5Nt486ArIZ2Mg8ygN28o62b/Vh2eNyQwt6aE7kia4XBzTh6cEQaUTA2DF/Ob9
	0cOzc+6a+W6Xl94r50ntJDS/FFW+aiYeRgY6PtrRD+7seDATb5bFgKVyE1tSEJdxZgbC2rzBrW6
	fU2DJe9AjkDslng3k5KQ+pSLFoHocooke+ZcBFTo92u2CM5RdE4+qJvlrlfcmLkf7D3R8zZE8AA
	UjSmbYlCyhvXusrRgn4PODXlEd2dkWV3ADRLa4lxQt4DPOAQQsOhhabggik6OJHxbN/k0n1DNCh
	Z7Op6MgOCMyUllo0mFidH0=
X-Received: by 2002:a05:690e:4396:b0:67d:b3b0:e040 with SMTP id 956f58d0204a3-67df44259f3mr9795151d50.28.1796266705620;
        Wed, 02 Dec 2026 18:58:25 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df337bfd7sm19615444d50.15.2026.12.02.18.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:58:23 -0800 (PST)
Date: Wed, 02 Dec 2026 18:58:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 1/2] kho: skip bootmem setup in kho_init() if bootmem
	was inherited
In-Reply-To: <2vxzmrqouex7.fsf@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
	<ac61194cf889a29d390438b68ee9fd30e28d468b.1796126791.git.chris@chrisdown.name>
	<2vxzmrqouex7.fsf@kernel.org>
Message-ID: <axDazJEkW2g41SU7@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_185832_510230_69D42DA8 
X-CRM114-Status: UNSURE (   9.32  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Pratyush Yadav writes:
>Nit: I don't understand what "even if handover is dropped later" means.
>Doesn't the handover get dropped _before_ kho_init()?
>
>Also, perhaps "even if the handover fails" is better?

Yeah, it does, so "later" is wrong there. I'll change it to "even if the
handover failed" in v3.

>kho_memory_init_early() clears kho_in.bootmem_phys on failure. So this
>doesn't work. It clears it because kho_memory_init() uses to check if it
>should even try to retrieve preserved memory.
>
>Perhaps it should only clear fdt_phys and kho_memory_init() should check
>fdt_phys instead?

Good catch, thanks. I'll do that in v3. kho_memory_init() will also have
to skip kho_reserve_bootmem() in that case, otherwise it reserves new
areas that kho_init() then never releases.

While looking at that I noticed that kho_account_incoming_bootmem() and
kho_init()'s error path still check is_kho_boot() as well, so v3 will
switch those over too.

Thanks!

Chris

