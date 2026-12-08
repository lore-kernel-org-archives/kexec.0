Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4495E606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 20:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qP7SwOQU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yULWrpgS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=; b=qP7SwOQUA8OalY+beRVtHui+DO
	wWk2Z7cBch1bmK4rTkjKkNDNgMQ5amXaJvTICZ6aAlK2Y5VyBLiRaavS5V2AxLqjL2js9hy5c9hii
	o2emRKMsLcfTizdXDUi1+WaHL3qi8vc8fmcUslZeG3BajIumJZKs6dDx5L3arck4TikeWq64Z5why
	zvggRAU4Fy4rE7wCM7XuYluADWVrbK/TzQYtvgb6hc6JADH+D7nfMWm7M7eCxIDKWgJWYpW4oppbd
	S9eCA028D3hQ8QOzd1Hb+3izHX9RZhnimVMG+4/GA/JD4tgmDbm6cHoj2LvCb/BTxHjB5Y75t0Xue
	uZz8ImGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1WW-0000000AET3-1PMA;
	Tue, 08 Dec 2026 20:10:52 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1WO-0000000AES4-3cNr
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 20:10:46 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-67da3d03263so263911d50.1
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 12:10:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760643; cv=none;
        d=google.com; s=arc-20260327;
        b=eWM20d+yViv5z0IZdyCs9egwETPIOZDTunsBLT8gsvFIZhKz1dx7djuxsADGGGZSlI
         4HhZ012eK8ODx1XIlBrFbw18FdnmB0qentf/3LFGa2rGnyI/2DyqPyVDO7KVQAQKIFwI
         WDXwViQmtBzS/GS5F6DtlhzbYFtqt3cIdZn09BWk2AhVMpEF21fP6535N3R5Z7EYenPU
         E8vHu1KvYDR1qjGMQSCCAOOtZS8QzWG8HCoiRZu/UE8c+Z2UzJMGZjwYAOxwd/uG/79/
         cTAhdQyy9OrFqmCQnA50kO5MiSvpnvd6heAAFmB32F+5VuRIsk4DJfYUR3A+koqpchPj
         c1DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        fh=AvZGWV7Xo3VsJB3zSMGGRVICTlK/oPVeERmwBKhOyr0=;
        b=p6XVSC7glIHH7Tjp8PCFsmfY7J8EhTNPBjRTkv/nDjLNDsmp9s6SegIKZOIzd9zkfd
         BJ4fqriC5nmG8CUgaUPBjJCFUCN2F8EqvUxdyYFVMibhP+xRAm2AOMHbIbeK9d0jcj5q
         K+8xn6K+lNuhLb6KiZwZ3VMv6zIZGL+oFX2WxClRx+QeKYWkShwrWYl4yRiszmTHINM3
         FTIEGqs0oao3Z6yvNbnPRSXJFi9LqnRN82UyzSoGIRod98jNr0h2hzL2H0Klad6ko7J7
         cz7cn/YnEdiV6WMtNQJxEyILQgUkomC4wYFnQ/f9ZBQIT5B5UWwSNKofXjvn7/oQqNOI
         TQXg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796760643; x=1797365443; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        b=yULWrpgSMbqXDMoG+uQyBaEthEzvZAfLnE99aFGuLKYhfslI8PrBo6YNxgZRP0GLVT
         QtdIs6q4KB3J7h2yggcEmz4jGg2MmY5K8LmJHVFatlNJeY2y1nxoHaBqUSbYE+LdaQYi
         lqtELStCEZyK/E8HWLwFIYsUhnIFBx2rym6Ax6d1trsaPnt8/hTp7ol0LkD/s4NU0jk0
         Nmk1tw1J916Hx68vjlYh2ciBvcEILymKbQ/NEH2gW2LYTPIWxZgeArSaypySgvZ4OZjJ
         H9QjfKvBB6gBx6k/DNSBp7/7/oKbW3k0PUyzMqx6lT34plyOxlzlbZh4br1oe6+O+SSY
         HePg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760643; x=1797365443;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        b=URe/bIOhkM43Dj4EA338TqWCDUglNEPkudGH8YJZ5dzxjmAeoVYzqyiqxW+nuq6uTz
         cG4kDqSNoyUIOXUkqMShbgYQNUW/tI35wpsyWlUHPnLGQjkYV0pKG5UCjxmqYf4MhroU
         pwRBLNmsluG/fFaOLiMSkl9/BAjmysQHO98fWa31eI1igBgOAsUdahyxTlXek/k3/x7b
         FVBuizkaJPuMk7yL5acbh3He/OvhYQ4japWh8duGyF9935B+YKtRyxpLLzzkhBRKtQMn
         TRBebBMMDqgjFfWef8x0w459lotybVzoDCLkG8FplGHO3lXbO2baiTvx6YrsHKGgf6NP
         hBNQ==
X-Forwarded-Encrypted: i=1; AL+hErEufK80ilFVB6/DLe7Wv8YGg4JRWr6djJ9p7IzwP756/zAl8BVo2Vqqx4rtxf8m5bTRPOBgag==@lists.infradead.org
X-Gm-Message-State: AB4q+uGJHNAUC1lM6J67eRbnflclEUYvxjQoh0aqJZkdHVBy6RELOEkh
	XxrRj83cEUvh2v0eHLNcVXuIZ4U890nPeNiF5WC6qnBuQHA1MwRq1jCLM2ArOlMf5wIwRUkZEdo
	V/VK22JWK3qikVZPJDT0TNl70/YdtVX8=
X-Gm-Gg: AZFdTZf4zwK8l6iqjIQzxNuxWiKpV/DdFwDw3gW80f53xyAIPiciM8cig5h6u2CpzFo
	dirWUTE24mwmLQ94vGGS4PdUR2JQhhShi4MRKKokJN6kp+Ima5sqpkIOD84SkzRf6Xzhuh16LEx
	FhgMx8LGYgfifg/gfZspctIehh/NsXGP2+iIHToLrOULXhqmfk0Bkv/DIvC5KBhOpRjh2X05uEX
	XwKY2H/RrDBQf8bTe4FeTXvpx66fybVE2Es26LFV1cZmxfQ7/vUVhiZ9UQlcT7B5ILcZ/hyoqI+
	syNPic9ZllntGx26LtQgkrcmYkaQkUGOWmGGRrEFd/wN+3oQSAPjQiG3uEFgEK1cUpsfGMgW2ZN
	xlsBqH212uROHi0hT2Rzf/iKlgDWOUDNnfeUNtTns5r+ne6qcPS3E525SkZI=
X-Received: by 2002:a05:690e:80b:20b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-6802db2e7ccmr40982d50.74.1796760643435; Tue, 08 Dec 2026
 12:10:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?RWZlIGF0YSBHw7xs?= <efeataguljob@gmail.com>
Date: Tue, 8 Dec 2026 23:10:30 +0300
X-Gm-Features: Aa3M54p6PhKdanBuUZ9sJiw9G4uhqrak6yT0hakMhVvd8aTYyPPDVM9omC2dlk4
Message-ID: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
Subject: Re: [BUG] KHO handover hangs when memmap reserves PMEM
To: chris.bainbridge@canonical.com
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, jasonmiu@google.com, 
	pratyush@kernel.org, graf@amazon.com, ran.xiaokai@zte.com.cn, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_121044_909539_91B82866 
X-CRM114-Status: UNSURE (   4.32  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

I saw that Ubuntu 26.10 disabled KHO by default as a workaround.
Has the upstream handover hang with memmap= been fixed, or is anyone
working on it? I'd like to check whether it still occurs on current
mainline.

Thanks,
Efe

