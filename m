Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CE9606A68D
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 08:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mDs4Icdz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJzza7dz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=; b=mDs4Icdzx+hDFX
	lP3fjZBgcnuMif9GqXihS2IkWGoYRVp6R+bmmZJjohDHFdMzyqxx6SgwSlFuXbNJY1SWkPrGshcnC
	J5fNxL4k0ZhcAWxJaaDSNGoOrfBdH/NGUllb0xxCfvdl+2EybNmzUxinrGqBygqAg6tiY+MrohPKo
	J925Kg8/0fqxER75KGISPgcML2TShdY0kdgF3QdhBjuGLcevLOJWOqikTWxVtTcg2uRgkSbZfXNGX
	gLSTlM1AcPfH5ghNpG9FWPuDjRQhSDAMXl5Jd17TzSKQ8teBhosKYUzOqEVi0Q+Ww8I5pfFJRr/fq
	5YBk9b/NyILYiHP6Quvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvtK-000000003Jq-3F5a;
	Fri, 11 Dec 2026 08:22:10 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvsx-000000002vi-0Ur4
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 08:21:48 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so2357055e9.3
        for <kexec@lists.infradead.org>; Fri, 11 Dec 2026 00:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977305; x=1797582105; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
        b=cJzza7dzcU/3ClTLQ3Ph8CNmXKNFxUOEbupyFgbCi75ENnaG9PFhI533ZzIqNalLOQ
         R3XTxAMepbYWruMohG2AEq8JRZ001ftTgw4YRteEhxZUYovsStpUFWnCyA8M94hZ0ViK
         zj12zmwyzJeqW3nF5wzkBIRpvWSNJB4I0ByF+X6ESRiGLXiYoaKnAGZvJYDJZH01lJ7U
         Ea0cvleHzI1n+LcQnCUZkX4zk7BxO9hRXpOHXLltDNl/tDZ2++NY/0FzzUltPUshPsxL
         95cUYP+C3Gu4sL8JDf9K7nPhoNUS3ZKtnEBF+E/TEvz0kemobW08+4i2HJJksp34NnNy
         BxYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977305; x=1797582105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
        b=bGAbb43YiY109wfMyb8dkZ4twuG7LuAWRQERKwEkuWTQZS40yavVdj4OOJPefywWxS
         9dk/cnjVDT3H0gIBXTseyBUZ7EFqeG5t4DgksZ6N0U95ys48pCK+REsxuP2oZDBDalfO
         A7cd4xie89TNITsnEpMjs9z951qMS8jMV1Ik5yj4KB7nJ0DShs26YgeeLSuBhw95gvel
         rmHGHvH0Wy/OgjOtkyvyEhEylhlp3qi3RyWG7Grio8K4fQy77bVeCqaHq/KahFegQyBI
         RjSi6x+Rix89svJ+4ji4kRhcOLKPc4WtnfnNxcZqgiZWcHXa0ELxw07IltxkypHFLldj
         CYjw==
X-Forwarded-Encrypted: i=1; AL+hErFpdGnKZCumuR9nwVrx3ZgXVfoZD/wyk23FnDisj+e4JyIsAmtCB12C28YX2n9PJUsKiUBhKg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8CPBWQwOkPF6T8H8XaUJ7opgCHoAj1wTCGS6iEYW6Bfjb//ybS
	gq3LzftHW91Np0ZmaF/Wz4A0flhk9vyXHIP5d0ZoSUxD8D3Pck/s/4S0
X-Gm-Gg: AZFdTZcEW9EhpaNSdZIn5w7rMFwfoayb21HZ3G4hKNW/B0nI8CqOdwLq7fXlbFvDh8T
	mYZFe7foP/Dc5oqz5fBxBYkspSDKC+CEAhEbqFRhIgB7FZYoug66hhS2cU5nGvMjj3wy6z1yO8e
	+z3GXSaxjXcKYiD2D4nYne4DurL1W1FgENOuo0kB/fTyzHIFNFWfEPD4/12uI7V6ns4DDKwR8a6
	sdBw3mRT8DC/CM4MQk9I2HicjYAEm8pxrlKM5Db10KYF/jFpWMnFV50X8FzHrMQh+EFGMr7qwFY
	px5Ehh7Sz/uF2hn3IIZYc8Gyh/mzZe//iOx/Nb5/5Lc3PVtKmNwwX52nmKwUIAQ8QYIFqu6K6zK
	8tL9Clfw70BNdxmRxGRuTyNsGFmeT7G2Ah5zm1wjZORKotnUBFqnplom3QritC6Zc/WFbu0/Mes
	IT0ETnF/ks2muAuOvG3LNydI7OA3cUuDVxQtFTbX3aS1/1JyAHHZFWyjelKBPgBmvg2T9mwX6s5
	VqnJXU8wIhNDqG+QkFBL9tvPgOkpLQeFaZ190pDHUW02/Cx+0BEuGIO87GprxP/qG/j4x18+qTT
	iDbmITh47D0nWXhWBSqtFKl8L7M4iA1/AsLMW+Riw3+HvmiwCF2ar00kTYnrAag7lfrCZPlE91Z
	RVA==
X-Received: by 2002:a05:600c:350c:b0:4bc:2534:2e09 with SMTP id 5b1f17b1804b1-4bc27a2e38bmr29609865e9.19.1796977305107;
        Fri, 11 Dec 2026 00:21:45 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm27289815e9.2.2026.12.11.00.21.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:21:44 -0800 (PST)
Message-ID: <89b3b0ca-2f15-4434-8501-6d53d0c8ce76@gmail.com>
Date: Fri, 11 Dec 2026 09:21:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, kexec@lists.infradead.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org
Cc: Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav
 <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_002147_207417_6E05D752 
X-CRM114-Status: UNSURE (   7.09  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 1:13 PM, Mike Rapoport (Microsoft) wrote:
> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

